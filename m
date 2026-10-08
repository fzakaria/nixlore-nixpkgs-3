From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware: add modules for a range of aarch64 chromebooks
Date: Thu, 08 Oct 2026 16:15:21 +0000
Message-ID: <571791.patch.2c22d2027444@nixpkgs.nixlore.dev>
In-Reply-To: <571791@nixpkgs.nixlore.dev>
References: <571791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571791/commits/2c22d2027444c4de671a450a0ab30d256090e596
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/all-hardware.nix | 47 ++++++++++++++++++++++---
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 9b7240e0bd30..8f83c7671f08 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -139,9 +139,24 @@ in
       #  - early storage (e.g. USB) support
 
       # Broadcom
-
       "pcie-brcmstb"
 
+      # MediaTek
+      "pwm-mtk-disp"
+      "mediatek-drm"
+      "mtk_dp"
+      "phy-mtk-dp"
+      "phy-mtk-mipi-dsi-drv"
+      "spmi-mtk-pmif"
+
+      # Qualcomm
+      "i2c-qcom-geni"
+      "spi-geni-qcom"
+      "dispcc-sc7180"
+      "phy-qcom-qusb2"
+      "phy-qcom-qmp-combo"
+      "msm"
+
       # Rockchip
       "dw-hdmi"
       "dw-mipi-dsi"
@@ -152,9 +167,25 @@ in
 
       # Misc. uncategorized hardware
 
-      # Used for some platform's integrated displays
+      # Panels for some platform's integrated displays
       "panel-simple"
+      "panel-edp"
+      "panel-boe-tv101wum-nl6"
+      "panel-himax-hx83102"
+      "panel-ilitek-ili9882t"
+      "panel-samsung-atna33xc20"
+      "panel-visionox-rm69299"
+
+      # DRM bridges for some platform's integrated displays
+      "analogix-anx6345"
+      "anx7625"
+      "ite-it6505"
+      "parade-ps8640"
+      "ti-sn65dsi86"
+
+      # PWM backlight
       "pwm-bl"
+      "pwm-cros-ec"
 
       # Power supply drivers, some platforms need them for USB
       "axp20x-ac-power"
@@ -165,9 +196,15 @@ in
       # Reset controllers
       "reset-raspberrypi" # Triggers USB chip firmware load.
 
-      # Misc "weak" dependencies
-      "analogix-dp"
-      "analogix-anx6345" # For DP or eDP (e.g. integrated display)
+      # Keyboard
+      "cros_ec_keyb" # Clamshell / 360 Chromebooks
+      "hid-google-hammer" # Detachables Chromebooks
+
+      # Special USB drivers
+      "onboard_usb_dev"
+
+      # Some hardware tunnels thruogh the ChromeOS embedded controller
+      "cros_ec_spi"
     ];
 
     # Include lots of firmware.
