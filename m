From: "Gerd Sattler" <gerd@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/applespi: Init configuration flag
Date: Wed, 05 Dec 2018 02:06:44 +0000
Message-ID: <51539.patch.14f23c1e98b3@nixpkgs.nixlore.dev>
In-Reply-To: <51539@nixpkgs.nixlore.dev>
References: <51539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51539/commits/14f23c1e98b34ba38e4a848b36f4108e1e8f48a1
X-GitHub-Login: justgerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/applespi.nix | 35 +++++++++++++++++++++++++++++
 nixos/modules/module-list.nix       |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 nixos/modules/hardware/applespi.nix

diff --git a/nixos/modules/hardware/applespi.nix b/nixos/modules/hardware/applespi.nix
new file mode 100644
index 000000000000..152dd4e60785
--- /dev/null
+++ b/nixos/modules/hardware/applespi.nix
@@ -0,0 +1,35 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.hardware.applespi;
+
+  kernelPackages = config.boot.kernelPackages;
+
+in
+
+{
+
+  options.hardware.applespi.enable = mkEnableOption "applespi kernel module";
+
+  config = mkIf cfg.enable {
+
+    boot.kernelModules = [ "applespi" "spi_pxa2xx_platform" "spi_pxa2xx_pci" ];
+
+    boot.extraModulePackages = [ kernelPackages.applespi ];
+
+    # unload module during suspend/hibernate as it crashes the whole system
+    powerManagement.powerDownCommands = ''
+      ${pkgs.kmod}/bin/lsmod | ${pkgs.gnugrep}/bin/grep -q "^applespi" && ${pkgs.kmod}/bin/rmmod -f -v applespi
+    '';
+
+    # and load it back on resume
+    powerManagement.resumeCommands = ''
+      ${pkgs.kmod}/bin/modprobe -v applespi
+    '';
+
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7a6fbab7c36e..6728ed8535de 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -34,6 +34,7 @@
   ./config/vpnc.nix
   ./config/zram.nix
   ./hardware/all-firmware.nix
+  ./hardware/applespi.nix
   ./hardware/brightnessctl.nix
   ./hardware/ckb-next.nix
   ./hardware/cpu/amd-microcode.nix
