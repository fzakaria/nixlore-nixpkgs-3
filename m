From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-firmware.nix: only include firware for the host platform
Date: Sun, 19 May 2019 17:52:12 +0000
Message-ID: <61716.patch.fe4e866e43de@nixpkgs.nixlore.dev>
In-Reply-To: <61716@nixpkgs.nixlore.dev>
References: <61716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61716/commits/fe4e866e43deacb3766c7e7a898f47d7ee13b818
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/all-firmware.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index c79be810eefd..2ee8723d0b49 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -3,6 +3,11 @@
 with lib;
 
 let
+  # copy pasted from check-meta.nix
+  checkPlatform = attrs: let
+    anyMatch = lib.any (lib.meta.platformMatch pkgs.stdenv.hostPlatform);
+  in anyMatch (attrs.meta.platforms or lib.platforms.all) &&
+    ! anyMatch (attrs.meta.badPlatforms or []);
   cfg = config.hardware;
 in {
 
@@ -34,7 +39,7 @@ in {
 
   config = mkMerge [
     (mkIf (cfg.enableAllFirmware || cfg.enableRedistributableFirmware) {
-      hardware.firmware = with pkgs; [
+      hardware.firmware = lib.filter checkPlatform (with pkgs; [
         firmwareLinuxNonfree
         intel2200BGFirmware
         rtl8192su-firmware
@@ -44,10 +49,10 @@ in {
         zd1211fw
         alsa-firmware
         openelec-dvb-firmware
-      ] ++ optional (pkgs.stdenv.hostPlatform.isAarch32 || pkgs.stdenv.hostPlatform.isAarch64) raspberrypiWirelessFirmware
-        ++ optionals (versionOlder config.boot.kernelPackages.kernel.version "4.13") [
+        raspberrypiWirelessFirmware
+      ] ++ optionals (versionOlder config.boot.kernelPackages.kernel.version "4.13") [
         rtl8723bs-firmware
-      ];
+      ]);
     })
     (mkIf cfg.enableAllFirmware {
       assertions = [{
@@ -58,13 +63,13 @@ in {
             An alternative is to use the hardware.enableRedistributableFirmware option.
         '';
       }];
-      hardware.firmware = with pkgs; [
+      hardware.firmware = lib.filter checkPlatform (with pkgs; [
         broadcom-bt-firmware
         b43Firmware_5_1_138
         b43Firmware_6_30_163_46
         b43FirmwareCutter
         facetimehd-firmware
-      ];
+      ]);
     })
   ];
 }
