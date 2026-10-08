From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware: add modules for a range of aarch64 chromebooks
Date: Thu, 08 Oct 2026 16:15:21 +0000
Message-ID: <571791.patch.cce0ceefbf73@nixpkgs.nixlore.dev>
In-Reply-To: <571791@nixpkgs.nixlore.dev>
References: <571791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571791/commits/cce0ceefbf733b0f62dcd9bba5971c3e1109b60f
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/all-hardware.nix | 76 +++++++++++++++++++++++--
 1 file changed, 71 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 9b7240e0bd30..5ca2817dbc0f 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -139,9 +139,41 @@ in
       #  - early storage (e.g. USB) support
 
       # Broadcom
-
       "pcie-brcmstb"
 
+      # MediaTek
+      "mediatek-drm"
+      "mt6315-regulator"
+      "mtk_dp"
+      "pcie-mediatek-gen3"
+      "phy-mtk-dp"
+      "phy-mtk-mipi-dsi-drv"
+      "phy-mtk-pcie"
+      "pwm-mtk-disp"
+      "spmi-mtk-pmif"
+
+      # Qualcomm
+      "dispcc-sc7180"
+      "dispcc-x1e80100"
+      "gpucc-sc7180"
+      "gpucc-x1e80100"
+      "gpucc-x1p42100"
+      "i2c-qcom-geni"
+      "msm"
+      "phy-nxp-ptn3222"
+      "phy-qcom-edp"
+      "phy-qcom-eusb2-repeater"
+      "phy-qcom-qmp-combo"
+      "phy-qcom-qmp-pcie"
+      "phy-qcom-qmp-ufs"
+      "phy-qcom-qmp-usb"
+      "phy-qcom-qusb2"
+      "phy-snps-eusb2"
+      "pmic_glink_altmode"
+      "qcom-refgen-regulator"
+      "spi-geni-qcom"
+      "ufs-qcom"
+
       # Rockchip
       "dw-hdmi"
       "dw-mipi-dsi"
@@ -152,9 +184,33 @@ in
 
       # Misc. uncategorized hardware
 
-      # Used for some platform's integrated displays
+      # Panels for some platform's integrated displays
+      "panel-boe-tv101wum-nl6"
+      "panel-edp"
+      "panel-himax-hx83102"
+      "panel-ilitek-ili9882t"
+      "panel-samsung-atna33xc20"
       "panel-simple"
+      "panel-visionox-rm69299"
+
+      # DRM bridges for some platform's integrated displays
+      "acer-aspire1-ec"
+      "analogix-anx6345"
+      "anx7625"
+      "display-connector"
+      "ite-it6505"
+      "parade-ps8640"
+      "simple-bridge"
+      "ti-sn65dsi86"
+
+      # USB Type-C muxes / retimers, DisplayPort depends on them
+      "gpio-sbu-mux"
+      "ps883x"
+
+      # PWM backlight
+      "leds-qcom-lpg"
       "pwm-bl"
+      "pwm-cros-ec"
 
       # Power supply drivers, some platforms need them for USB
       "axp20x-ac-power"
@@ -165,9 +221,19 @@ in
       # Reset controllers
       "reset-raspberrypi" # Triggers USB chip firmware load.
 
-      # Misc "weak" dependencies
-      "analogix-dp"
-      "analogix-anx6345" # For DP or eDP (e.g. integrated display)
+      # Keyboard
+      "cros_ec_keyb"
+      "i2c-hid-of"
+      "surface_aggregator_hub"
+      "surface_aggregator_registry"
+      "surface_hid"
+
+      # Special USB drivers
+      "onboard_usb_dev"
+
+      # Some hardware tunnels through the ChromeOS embedded controller
+      "cros-ec-regulator"
+      "cros_ec_spi"
     ];
 
     # Include lots of firmware.
