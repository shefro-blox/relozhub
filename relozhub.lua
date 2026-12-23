--// ============================================
--// Reloz Hub — Blox Fruits
--// ============================================

local LINK        = "https://link-target.net/10699010/Z6FEcXGBVHdL"  -- ← YOUR LINK
local CORRECT_KEY = "F182-$82¥€2$-#2π2!"

--// Services
local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService       = game:GetService("GuiService")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("RelozHub") then
    playerGui.RelozHub:Destroy()
end

--// Theme
local COL_BG         = Color3.fromRGB(9, 14, 28)
local COL_CARD       = Color3.fromRGB(15, 23, 42)
local COL_TITLE_BAR  = Color3.fromRGB(14, 22, 42)
local COL_GOLD       = Color3.fromRGB(255, 196, 76)
local COL_GOLD_HOVER = Color3.fromRGB(255, 215, 115)
local COL_GOLD_PRESS = Color3.fromRGB(225, 165, 45)
local COL_BLUE       = Color3.fromRGB(65, 150, 255)
local COL_BLUE_HOVER = Color3.fromRGB(88, 175, 255)
local COL_BLUE_PRESS = Color3.fromRGB(45, 122, 225)
local COL_CYAN       = Color3.fromRGB(96, 200, 255)
local COL_CYAN_LT    = Color3.fromRGB(140, 225, 255)
local COL_STROKE     = Color3.fromRGB(36, 58, 102)
local COL_TEXT       = Color3.fromRGB(235, 242, 255)
local COL_SUBTEXT    = Color3.fromRGB(135, 155, 190)
local COL_INPUT_BG   = Color3.fromRGB(12, 19, 36)
local COL_RED        = Color3.fromRGB(235, 85, 95)
local COL_RED_LOGO   = Color3.fromRGB(255, 65, 85)

--// ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name           = "RelozHub"
screenGui.ResetOnSpawn   = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder   = 999
screenGui.Parent         = playerGui

--// ============ MAIN FRAME ============
local main = Instance.new("Frame")
main.Name             = "MainFrame"
main.Size             = UDim2.new(0, 360, 0, 360)
main.Position         = UDim2.new(0.5, -180, 0.5, -180)
main.BackgroundColor3 = COL_BG
main.BorderSizePixel  = 0
main.Active           = true
main.Parent           = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 18)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Thickness = 1.5
mainStroke.Color     = Color3.fromRGB(48, 120, 220)
mainStroke.Transparency = 0.15
mainStroke.Parent    = main

local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 20, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 11, 22)),
})
mainGradient.Rotation = 90
mainGradient.Parent   = main

--// ============ TITLE BAR ============
local titleBar = Instance.new("Frame")
titleBar.Name             = "TitleBar"
titleBar.Size             = UDim2.new(1, 0, 0, 68)
titleBar.BackgroundColor3 = COL_TITLE_BAR
titleBar.BackgroundTransparency = 0.15
titleBar.BorderSizePixel  = 0
titleBar.Parent           = main

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 18)
titleCorner.Parent = titleBar

local titleFix = Instance.new("Frame")
titleFix.Size             = UDim2.new(1, 0, 0, 20)
titleFix.Position         = UDim2.new(0, 0, 1, -20)
titleFix.BackgroundColor3 = COL_TITLE_BAR
titleFix.BackgroundTransparency = 0.15
titleFix.BorderSizePixel  = 0
titleFix.Parent           = titleBar

local titleLine = Instance.new("Frame")
titleLine.Size             = UDim2.new(1, 0, 0, 1)
titleLine.Position         = UDim2.new(0, 0, 1, -1)
titleLine.BackgroundColor3 = COL_CYAN
titleLine.BackgroundTransparency = 0.65
titleLine.BorderSizePixel  = 0
titleLine.Parent           = titleBar

--// Red R Logo (Header)
local logoBox = Instance.new("Frame")
logoBox.Name             = "RelozLogo"
logoBox.Size             = UDim2.new(0, 44, 0, 44)
logoBox.Position         = UDim2.new(0, 14, 0.5, -22)
logoBox.BackgroundColor3 = Color3.fromRGB(42, 10, 18)
logoBox.BorderSizePixel  = 0
logoBox.Parent           = titleBar

local logoCorner = Instance.new("UICorner")
logoCorner.CornerRadius = UDim.new(1, 0)
logoCorner.Parent = logoBox

local logoStroke = Instance.new("UIStroke")
logoStroke.Thickness = 1.5
logoStroke.Color     = COL_RED_LOGO
logoStroke.Transparency = 0.1
logoStroke.Parent    = logoBox

local logoGrad = Instance.new("UIGradient")
logoGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 20, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 8, 14)),
})
logoGrad.Rotation = 135
logoGrad.Parent   = logoBox

local logoText = Instance.new("TextLabel")
logoText.Size              = UDim2.new(1, 0, 1, 0)
logoText.BackgroundTransparency = 1
logoText.Text              = "R"
logoText.TextColor3        = COL_RED_LOGO
logoText.Font              = Enum.Font.GothamBlack
logoText.TextSize          = 24
logoText.Parent            = logoBox

--// Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Size              = UDim2.new(1, -160, 0, 26)
titleLabel.Position          = UDim2.new(0, 68, 0, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.Text              = "Reloz Hub"
titleLabel.TextColor3        = COL_CYAN_LT
titleLabel.Font              = Enum.Font.GothamBlack
titleLabel.TextSize          = 20
titleLabel.TextXAlignment    = Enum.TextXAlignment.Left
titleLabel.Parent            = titleBar

local titleGrad = Instance.new("UIGradient")
titleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 248, 255)),
    ColorSequenceKeypoint.new(1, COL_CYAN),
})
titleGrad.Parent = titleLabel

--// Subtitle
local subtitle = Instance.new("TextLabel")
subtitle.Size              = UDim2.new(1, -160, 0, 18)
subtitle.Position          = UDim2.new(0, 68, 0, 36)
subtitle.BackgroundTransparency = 1
subtitle.Text              = "⚔  Blox Fruits  ⚔"
subtitle.TextColor3        = COL_SUBTEXT
subtitle.Font              = Enum.Font.GothamBold
subtitle.TextSize          = 11
subtitle.TextXAlignment    = Enum.TextXAlignment.Left
subtitle.Parent            = titleBar

--// Minimize button
local minBtn = Instance.new("TextButton")
minBtn.Size             = UDim2.new(0, 30, 0, 30)
minBtn.Position         = UDim2.new(1, -74, 0.5, -15)
minBtn.BackgroundColor3 = Color3.fromRGB(22, 34, 60)
minBtn.BorderSizePixel  = 0
minBtn.Text             = "−"
minBtn.TextColor3       = COL_TEXT
minBtn.Font             = Enum.Font.GothamBold
minBtn.TextSize         = 22
minBtn.AutoButtonColor  = false
minBtn.Parent           = titleBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minBtn

local minStroke = Instance.new("UIStroke")
minStroke.Thickness = 1
minStroke.Color     = COL_STROKE
minStroke.Parent    = minBtn

--// Close button
local closeBtn = Instance.new("TextButton")
closeBtn.Size             = UDim2.new(0, 30, 0, 30)
closeBtn.Position         = UDim2.new(1, -38, 0.5, -15)
closeBtn.BackgroundColor3 = Color3.fromRGB(22, 34, 60)
closeBtn.BorderSizePixel  = 0
closeBtn.Text             = "×"
closeBtn.TextColor3       = COL_TEXT
closeBtn.Font             = Enum.Font.GothamBold
closeBtn.TextSize         = 20
closeBtn.AutoButtonColor  = false
closeBtn.Parent           = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

local closeStroke = Instance.new("UIStroke")
closeStroke.Thickness = 1
closeStroke.Color     = COL_STROKE
closeStroke.Parent    = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

--// ============ CARD ============
local card = Instance.new("Frame")
card.Name             = "KeyCard"
card.Size             = UDim2.new(1, -28, 0, 256)
card.Position         = UDim2.new(0, 14, 0, 76)
card.BackgroundColor3 = COL_CARD
card.BorderSizePixel  = 0
card.Parent           = main

local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 14)
cardCorner.Parent = card

local cardStroke = Instance.new("UIStroke")
cardStroke.Thickness = 1
cardStroke.Color     = COL_STROKE
cardStroke.Transparency = 0.2
cardStroke.Parent    = card

--// Pill badge
local pill = Instance.new("Frame")
pill.Size             = UDim2.new(0, 122, 0, 20)
pill.Position         = UDim2.new(0, 14, 0, 12)
pill.BackgroundColor3 = Color3.fromRGB(22, 40, 78)
pill.BorderSizePixel  = 0
pill.Parent           = card

local pillCorner = Instance.new("UICorner")
pillCorner.CornerRadius = UDim.new(1, 0)
pillCorner.Parent = pill

local pillStroke = Instance.new("UIStroke")
pillStroke.Thickness = 1
pillStroke.Color     = COL_BLUE
pillStroke.Transparency = 0.35
pillStroke.Parent    = pill

local pillText = Instance.new("TextLabel")
pillText.Size              = UDim2.new(1, 0, 1, 0)
pillText.BackgroundTransparency = 1
pillText.Text              = "BLOX FRUITS HUB"
pillText.TextColor3        = COL_CYAN_LT
pillText.Font              = Enum.Font.GothamBold
pillText.TextSize          = 9
pillText.Parent            = pill

--// Info text
local infoText = Instance.new("TextLabel")
infoText.Size              = UDim2.new(1, -28, 0, 28)
infoText.Position          = UDim2.new(0, 14, 0, 38)
infoText.BackgroundTransparency = 1
infoText.Text              = "Click 'Get Key' and paste the link in your browser to get your key."
infoText.TextColor3        = COL_SUBTEXT
infoText.Font              = Enum.Font.Gotham
infoText.TextSize          = 10
infoText.TextWrapped       = true
infoText.TextXAlignment    = Enum.TextXAlignment.Left
infoText.Parent            = card

--// Get Key button
local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size             = UDim2.new(1, -28, 0, 44)
getKeyBtn.Position         = UDim2.new(0, 14, 0, 72)
getKeyBtn.BackgroundColor3 = COL_BLUE
getKeyBtn.BorderSizePixel  = 0
getKeyBtn.Text             = "🔑  Get Key"
getKeyBtn.TextColor3       = Color3.fromRGB(255, 255, 255)
getKeyBtn.Font             = Enum.Font.GothamBold
getKeyBtn.TextSize         = 15
getKeyBtn.AutoButtonColor  = false
getKeyBtn.Parent           = card

local getKeyCorner = Instance.new("UICorner")
getKeyCorner.CornerRadius = UDim.new(0, 10)
getKeyCorner.Parent = getKeyBtn

local getKeyGrad = Instance.new("UIGradient")
getKeyGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(56, 132, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(115, 205, 255)),
})
getKeyGrad.Parent = getKeyBtn

local getKeyStroke = Instance.new("UIStroke")
getKeyStroke.Thickness = 1.2
getKeyStroke.Color     = COL_CYAN
getKeyStroke.Transparency = 0.25
getKeyStroke.Parent    = getKeyBtn

--// Status label
local statusLabel = Instance.new("TextLabel")
statusLabel.Size              = UDim2.new(1, -28, 0, 26)
statusLabel.Position          = UDim2.new(0, 14, 0, 120)
statusLabel.BackgroundTransparency = 1
statusLabel.Text              = ""
statusLabel.TextColor3        = COL_CYAN_LT
statusLabel.Font              = Enum.Font.GothamMedium
statusLabel.TextSize          = 10
statusLabel.TextWrapped       = true
statusLabel.TextXAlignment    = Enum.TextXAlignment.Left
statusLabel.Parent            = card

--// Key label
local keyLabel = Instance.new("TextLabel")
keyLabel.Size              = UDim2.new(1, -28, 0, 14)
keyLabel.Position          = UDim2.new(0, 14, 0, 148)
keyLabel.BackgroundTransparency = 1
keyLabel.Text              = "ENTER KEY"
keyLabel.TextColor3        = COL_CYAN
keyLabel.Font              = Enum.Font.GothamBold
keyLabel.TextSize          = 10
keyLabel.TextXAlignment    = Enum.TextXAlignment.Left
keyLabel.Parent            = card

--// Key TextBox
local keyBox = Instance.new("TextBox")
keyBox.Size             = UDim2.new(1, -28, 0, 38)
keyBox.Position         = UDim2.new(0, 14, 0, 164)
keyBox.BackgroundColor3 = COL_INPUT_BG
keyBox.BorderSizePixel  = 0
keyBox.Text             = ""
keyBox.PlaceholderText  = "Paste your key here..."
keyBox.PlaceholderColor3 = Color3.fromRGB(80, 98, 130)
keyBox.TextColor3       = COL_TEXT
keyBox.Font             = Enum.Font.GothamMedium
keyBox.TextSize         = 13
keyBox.ClearTextOnFocus = false
keyBox.Parent           = card

local keyBoxCorner = Instance.new("UICorner")
keyBoxCorner.CornerRadius = UDim.new(0, 8)
keyBoxCorner.Parent = keyBox

local keyBoxStroke = Instance.new("UIStroke")
keyBoxStroke.Thickness = 1
keyBoxStroke.Color     = COL_STROKE
keyBoxStroke.Parent    = keyBox

--// Verify button
local verifyBtn = Instance.new("TextButton")
verifyBtn.Size             = UDim2.new(1, -28, 0, 40)
verifyBtn.Position         = UDim2.new(0, 14, 0, 208)
verifyBtn.BackgroundColor3 = COL_GOLD
verifyBtn.BorderSizePixel  = 0
verifyBtn.Text             = "✓  Verify Key"
verifyBtn.TextColor3       = Color3.fromRGB(18, 22, 35)
verifyBtn.Font             = Enum.Font.GothamBold
verifyBtn.TextSize         = 14
verifyBtn.AutoButtonColor  = false
verifyBtn.Parent           = card

local verifyCorner = Instance.new("UICorner")
verifyCorner.CornerRadius = UDim.new(0, 10)
verifyCorner.Parent = verifyBtn

local verifyGrad = Instance.new("UIGradient")
verifyGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 205, 85)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 175, 55)),
})
verifyGrad.Parent = verifyBtn

--// Footer
local footer = Instance.new("TextLabel")
footer.Size              = UDim2.new(1, -28, 0, 16)
footer.Position          = UDim2.new(0, 14, 1, -20)
footer.BackgroundTransparency = 1
footer.Text              = "●  Reloz Hub • Blox Fruits"
footer.TextColor3        = Color3.fromRGB(100, 125, 165)
footer.Font              = Enum.Font.GothamMedium
footer.TextSize          = 10
footer.TextXAlignment    = Enum.TextXAlignment.Left
footer.Parent            = main

--// ============ LOADING SCREEN ============
local loadingScreen = Instance.new("Frame")
loadingScreen.Name             = "LoadingScreen"
loadingScreen.Size             = UDim2.new(1, 0, 1, 0)
loadingScreen.Position         = UDim2.new(0, 0, 0, 0)
loadingScreen.BackgroundColor3 = Color3.fromRGB(6, 10, 20)
loadingScreen.BorderSizePixel  = 0
loadingScreen.Visible          = false
loadingScreen.ZIndex           = 10
loadingScreen.Parent           = screenGui

local loadGradient = Instance.new("UIGradient")
loadGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 22, 44)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(7, 12, 24)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 20, 38)),
})
loadGradient.Rotation = 90
loadGradient.Parent   = loadingScreen

--// Loading Red R Logo (centered, no overlap)
local loadLogo = Instance.new("Frame")
loadLogo.Size             = UDim2.new(0, 68, 0, 68)
loadLogo.Position         = UDim2.new(0.5, 0, 0.5, -185)
loadLogo.AnchorPoint      = Vector2.new(0.5, 0.5)
loadLogo.BackgroundColor3 = Color3.fromRGB(42, 10, 18)
loadLogo.BorderSizePixel  = 0
loadLogo.Parent           = loadingScreen

local loadLogoCorner = Instance.new("UICorner")
loadLogoCorner.CornerRadius = UDim.new(1, 0)
loadLogoCorner.Parent = loadLogo

local loadLogoStroke = Instance.new("UIStroke")
loadLogoStroke.Thickness = 2
loadLogoStroke.Color     = COL_RED_LOGO
loadLogoStroke.Parent    = loadLogo

local loadLogoGrad = Instance.new("UIGradient")
loadLogoGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 20, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 8, 14)),
})
loadLogoGrad.Rotation = 135
loadLogoGrad.Parent   = loadLogo

local loadLogoText = Instance.new("TextLabel")
loadLogoText.Size              = UDim2.new(1, 0, 1, 0)
loadLogoText.BackgroundTransparency = 1
loadLogoText.Text              = "R"
loadLogoText.TextColor3        = COL_RED_LOGO
loadLogoText.Font              = Enum.Font.GothamBlack
loadLogoText.TextSize          = 34
loadLogoText.Parent            = loadLogo

local loadTitle = Instance.new("TextLabel")
loadTitle.Size              = UDim2.new(0, 400, 0, 50)
loadTitle.Position          = UDim2.new(0.5, 0, 0.5, -105)
loadTitle.AnchorPoint       = Vector2.new(0.5, 0.5)
loadTitle.BackgroundTransparency = 1
loadTitle.Text              = "Reloz Hub"
loadTitle.TextColor3        = COL_CYAN_LT
loadTitle.Font              = Enum.Font.GothamBlack
loadTitle.TextSize          = 42
loadTitle.Parent            = loadingScreen

local loadTitleGrad = Instance.new("UIGradient")
loadTitleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 250, 255)),
    ColorSequenceKeypoint.new(1, COL_CYAN),
})
loadTitleGrad.Parent = loadTitle

local loadSub = Instance.new("TextLabel")
loadSub.Size              = UDim2.new(0, 400, 0, 24)
loadSub.Position          = UDim2.new(0.5, 0, 0.5, -62)
loadSub.AnchorPoint       = Vector2.new(0.5, 0.5)
loadSub.BackgroundTransparency = 1
loadSub.Text              = "⚔  BLOX FRUITS  ⚔"
loadSub.TextColor3        = COL_GOLD
loadSub.Font              = Enum.Font.GothamBold
loadSub.TextSize          = 14
loadSub.Parent            = loadingScreen

local pctLabel = Instance.new("TextLabel")
pctLabel.Size              = UDim2.new(0, 300, 0, 70)
pctLabel.Position          = UDim2.new(0.5, 0, 0.5, 0)
pctLabel.AnchorPoint       = Vector2.new(0.5, 0.5)
pctLabel.BackgroundTransparency = 1
pctLabel.Text              = "1%"
pctLabel.TextColor3        = COL_TEXT
pctLabel.Font              = Enum.Font.GothamBlack
pctLabel.TextSize          = 54
pctLabel.Parent            = loadingScreen

local barBg = Instance.new("Frame")
barBg.Size             = UDim2.new(0.6, 0, 0, 22)
barBg.Position         = UDim2.new(0.5, 0, 0.5, 55)
barBg.AnchorPoint      = Vector2.new(0.5, 0.5)
barBg.BackgroundColor3 = Color3.fromRGB(16, 26, 48)
barBg.BorderSizePixel  = 0
barBg.ClipsDescendants = true
barBg.Parent           = loadingScreen

local barBgCorner = Instance.new("UICorner")
barBgCorner.CornerRadius = UDim.new(1, 0)
barBgCorner.Parent = barBg

local barBgStroke = Instance.new("UIStroke")
barBgStroke.Thickness = 1.2
barBgStroke.Color     = Color3.fromRGB(45, 80, 140)
barBgStroke.Parent    = barBg

local fillBar = Instance.new("Frame")
fillBar.Size             = UDim2.new(0.01, 0, 1, 0)
fillBar.BackgroundColor3 = COL_BLUE
fillBar.BorderSizePixel  = 0
fillBar.Parent           = barBg

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = fillBar

local fillGradient = Instance.new("UIGradient")
fillGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(56, 132, 255)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(96, 210, 255)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(255, 205, 85)),
})
fillGradient.Parent = fillBar

--// ============ FUNCTIONS ============
local function updateProgress(pct)
    pct = math.clamp(pct, 0, 99)
    fillBar.Size  = UDim2.new(pct / 100, 0, 1, 0)
    pctLabel.Text = tostring(pct) .. "%"
end

local function runLoadingSequence()
    -- Phase 1: 1% → 90%  (~10s)
    for i = 1, 90, 2 do
        updateProgress(i)
        loadSub.Text = "⚔  BLOX FRUITS  •  " .. i .. "%  ⚔"
        task.wait(0.22)
    end
    updateProgress(90)

    -- Phase 2: 90% → 95%  (~6s)
    for i = 91, 95 do
        updateProgress(i)
        loadSub.Text = "Syncing Blox Fruits assets... " .. i .. "%"
        task.wait(1.2)
    end

    -- Phase 3: 95% → 99%  (~32s)
    for i = 96, 99 do
        updateProgress(i)
        loadSub.Text = "Finalizing connection... " .. i .. "%"
        task.wait(8)
    end

    -- STUCK AT 99% FOREVER
    updateProgress(99)
    loadSub.Text = "Almost there... 99%"
end

--// Button hover helper
local function addHoverEffect(btn, normalColor, hoverColor, pressColor)
    local function tween(color)
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = color}):Play()
    end
    btn.MouseEnter:Connect(function() tween(hoverColor) end)
    btn.MouseLeave:Connect(function() tween(normalColor) end)
    btn.MouseButton1Down:Connect(function() tween(pressColor) end)
    btn.MouseButton1Up:Connect(function() tween(hoverColor) end)
end

addHoverEffect(getKeyBtn, COL_BLUE, COL_BLUE_HOVER, COL_BLUE_PRESS)
addHoverEffect(verifyBtn, COL_GOLD, COL_GOLD_HOVER, COL_GOLD_PRESS)

--// Get Key handler
getKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        pcall(setclipboard, LINK)
    end
    pcall(function()
        GuiService:OpenUrl(LINK)
    end)

    statusLabel.Text       = "✅ Link copied! Paste it in your browser to get your key."
    statusLabel.TextColor3 = COL_CYAN_LT

    getKeyBtn.Text = "✓  Link Copied!"
    task.delay(2, function()
        if getKeyBtn and getKeyBtn.Parent then
            getKeyBtn.Text = "🔑  Get Key"
        end
    end)
end)

--// Verify handler
local verifying = false

local function attemptVerify()
    if verifying then return end

    local entered = keyBox.Text
    local trimmed = entered:match("^%s*(.-)%s*$")

    if entered == CORRECT_KEY or trimmed == CORRECT_KEY then
        verifying = true
        main.Visible          = false
        loadingScreen.Visible = true
        updateProgress(1)
        task.spawn(runLoadingSequence)
    else
        statusLabel.Text       = "❌ Invalid key. Try again."
        statusLabel.TextColor3 = COL_RED
        keyBoxStroke.Color     = COL_RED
        task.delay(0.3, function()
            keyBoxStroke.Color = COL_STROKE
        end)
    end
end

verifyBtn.MouseButton1Click:Connect(attemptVerify)

keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        attemptVerify()
    end
end)

--// Minimize toggle
local minimized = false
minBtn.MouseButton1Click:Connect(function()
    if verifying then return end
    minimized = not minimized
    card.Visible   = not minimized
    footer.Visible = not minimized
    if minimized then
        main.Size = UDim2.new(0, 360, 0, 68)
    else
        main.Size = UDim2.new(0, 360, 0, 360)
    end
end)

--// Dragging (title bar only)
do
    local dragging, dragInput, dragStart, startPos

    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
           or input.UserInputType == Enum.UserInputType.Touch then
            dragging  = true
            dragStart = input.Position
            startPos  = main.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    titleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
           or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end
