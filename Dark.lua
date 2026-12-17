-- Fake Dash + Spin (fırlanan dash)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- === UI ===
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeDashGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 60, 0, 60)
button.Position = UDim2.new(0, 20, 0.5, -30)
button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
button.BackgroundTransparency = 0.2
button.BorderSizePixel = 0
button.Text = "🏃"
button.TextScaled = true
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.SourceSansBold
button.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = button

-- === Spin Dash funksiyası ===
local isDashing = false

local function spinDash()
	if isDashing then return end
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local humanoid = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not humanoid then return end

	isDashing = true

	local startCF = hrp.CFrame
	local forward = startCF.LookVector * 15          -- irəli məsafə
	local duration = 0.35                            -- fırlanma müddəti
	local turns = 2                                  -- neçə dəfə tam fırlansın (360° x 2)

	local elapsed = 0
	local conn
	conn = game:GetService("RunService").Heartbeat:Connect(function(dt)
		elapsed = elapsed + dt
		local alpha = math.clamp(elapsed / duration, 0, 1)

		-- İrəli get + ətrafında fırlan
		local pos = startCF.Position + forward * alpha
		local spinAngle = math.rad(360 * turns) * alpha
		local newCF = CFrame.new(pos) * startCF.Rotation * CFrame.Angles(0, spinAngle, 0)
		hrp.CFrame = newCF

		if alpha >= 1 then
			conn:Disconnect()
			isDashing = false
		end
	end)
end

button.MouseButton1Click:Connect(function()
	spinDash()
	task.wait(1)
	spinDash()
end)

button.Activated:Connect(function()
	spinDash()
	task.wait(1)
	spinDash()
end)
