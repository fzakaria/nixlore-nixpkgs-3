From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] device-tree_rpi: remove
Date: Tue, 03 Sep 2019 07:33:53 +0000
Message-ID: <67989.patch.2507748674b2@nixpkgs.nixlore.dev>
In-Reply-To: <67989@nixpkgs.nixlore.dev>
References: <67989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67989/commits/2507748674b222fbb7838dba2c3b1f971af648ec
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These device trees are incompatible with the mainline kernel, as well as
linux_rpi. linux_rpi now bundles its own device-tree files and overlays,
so there is no use for these anymore.
---
 nixos/modules/hardware/device-tree.nix        |  3 +-
 .../linux/device-tree/raspberrypi.nix         | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/device-tree/raspberrypi.nix

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 793222396142..9fa64f8fef37 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -12,7 +12,7 @@ let
           The overlay file to apply, or '-' to apply parameters to the current
           device-tree.
         '';
-        example = literalExample "[\"\${pkgs.deviceTree_rpi.overlays}/w1-gpio.dtbo\"]";
+        example = literalExample "[\"\${pkgs.linuxPackages_rpi.kernel}/dtbs/overlays/w1-gpio.dtbo\"]";
       };
       params = mkOption {
         type = types.listOf types.str;
@@ -41,7 +41,6 @@ in {
         base = mkOption {
           default = "${config.boot.kernelPackages.kernel}/dtbs";
           defaultText = "\${config.boot.kernelPackages.kernel}/dtbs";
-          example = literalExample "pkgs.deviceTree_rpi";
           type = types.path;
           description = ''
             The package containing the base device-tree (.dtb) to boot. Contains
diff --git a/pkgs/os-specific/linux/device-tree/raspberrypi.nix b/pkgs/os-specific/linux/device-tree/raspberrypi.nix
deleted file mode 100644
index 5e99e870ac83..000000000000
--- a/pkgs/os-specific/linux/device-tree/raspberrypi.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenvNoCC, raspberrypifw }:
-
-stdenvNoCC.mkDerivation {
-  name = "raspberrypi-dtbs-${raspberrypifw.version}";
-  nativeBuildInputs = [ raspberrypifw ];
-
-  # Rename DTBs so u-boot finds them, like linux-rpi.nix
-  buildCommand = ''
-    mkdir -p $out/broadcom/
-    cd $out/broadcom/
-
-    cp ${raspberrypifw}/share/raspberrypi/boot/bcm*.dtb .
-
-    cp bcm2708-rpi-zero-w.dtb bcm2835-rpi-zero-w.dtb
-    cp bcm2708-rpi-b.dtb bcm2835-rpi-a.dtb
-    cp bcm2708-rpi-b.dtb bcm2835-rpi-b.dtb
-    cp bcm2708-rpi-b.dtb bcm2835-rpi-b-rev2.dtb
-    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-a-plus
-    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-b-plus
-    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-zero.dtb
-    cp bcm2708-rpi-cm.dtb bcm2835-rpi-cm.dtb
-    cp bcm2709-rpi-2-b.dtb bcm2836-rpi-2-b.dtb
-    cp bcm2710-rpi-3-b.dtb bcm2837-rpi-3-b.dtb
-    cp bcm2710-rpi-3-b-plus.dtb bcm2837-rpi-3-b-plus.dtb
-    cp bcm2710-rpi-cm3.dtb bcm2837-rpi-cm3.dtb
-    cp bcm2711-rpi-4-b.dtb bcm2838-rpi-4-b.dtb
-  '';
-
-  passthru = {
-    # Compatible overlays that may be used
-    overlays = "${raspberrypifw}/share/raspberrypi/boot/overlays";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e0f2060ef3d..c79b187ddec5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -179,8 +179,6 @@ in
 
   deviceTree = callPackage ../os-specific/linux/device-tree {};
 
-  device-tree_rpi = callPackage ../os-specific/linux/device-tree/raspberrypi.nix {};
-
   diffPlugins = (callPackage ../build-support/plugins.nix {}).diffPlugins;
 
   dieHook = makeSetupHook {} ../build-support/setup-hooks/die.sh;
