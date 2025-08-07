-- AdminVIP Painel - por samuel99
-- Proteções básicas (anti-kick / anti-ban / anti-detect)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

pcall(function()
    LocalPlayer.Character.Humanoid.BreakJointsOnDeath = false
end)

-- Funções utilitárias
local function protect()
    pcall(function()
        local mt = getrawmetatable(game)
        setreadonly(mt, false)
        local old = mt.__namecall
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if method == "Kick" then return end
            return old(self, ...)
        end)
    end)
end

protect()

-- Criar UI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "AdminVIP"

local OpenButton = Instance.new("TextButton", ScreenGui)
OpenButton.Size = UDim2.new(0, 60, 0, 60)
OpenButton.Position = UDim2.new(0, 10, 0.5, -30)
OpenButton.Text = "☰"
OpenButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
OpenButton.TextColor3 = Color3.new(1, 1, 1)
OpenButton.TextScaled = true
OpenButton.ZIndex = 10

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 250, 0, 400)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundTransparency = 1
Title.Text = "AdminVIP - samuel99"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true

local PlayerBox = Instance.new("TextBox", MainFrame)
PlayerBox.Size = UDim2.new(0.9, 0, 0, 30)
PlayerBox.Position = UDim2.new(0.05, 0, 0, 40)
PlayerBox.PlaceholderText = "Nome do jogador"
PlayerBox.Text = ""
PlayerBox.TextScaled = true
PlayerBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

local function createButton(name, posY, callback)
    local btn = Instance.new("TextButton", MainFrame)
    btn.Size = UDim2.new(0.9, 0, 0, 30)
    btn.Position = UDim2.new(0.05, 0, 0, posY)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextScaled = true
    btn.MouseButton1Click:Connect(callback)
end

-- Comandos
local function getTarget()
    return Players:FindFirstChild(PlayerBox.Text)
end

createButton("Kick", 80, function()
    local target = getTarget()
    if target then target:Kick("Você foi kickado pelo AdminVIP.") end
end)

createButton("Fake Kick", 120, function()
    StarterGui:SetCore("SendNotification", {
        Title = "Kickado";
        Text = "Você foi kickado pelo AdminVIP.";
        Duration = 3
    })
end)

createButton("Jail", 160, function()
    local target = getTarget()
    if target and target.Character then
        local jail = Instance.new("Part", workspace)
        jail.Anchored = true
        jail.Size = Vector3.new(6,6,6)
        jail.Position = target.Character.HumanoidRootPart.Position
        jail.Transparency = 0.5
        jail.Name = "AdminJail_"..target.Name
    end
end)

createButton("Unjail", 200, function()
    for _, v in pairs(workspace:GetChildren()) do
        if v.Name == "AdminJail_"..PlayerBox.Text then
            v:Destroy()
        end
    end
end)

createButton("Freeze", 240, function()
    local target = getTarget()
    if target and target.Character then
        target.Character.HumanoidRootPart.Anchored = true
    end
end)

createButton("Noclip", 280, function()
    RunService.Stepped:Connect(function()
        for _, p in pairs(LocalPlayer.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end)
end)

createButton("Fly", 320, function()
    loadstring(game:HttpGet("https://pastebin.com/raw/V5yR2nVJ"))()
end)

createButton("Bang", 360, function()
    local target = getTarget()
    if target then
        game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer("/e bang "..target.Name, "All")
    end
end)

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)
