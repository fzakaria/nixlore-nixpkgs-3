From: "Cryolitia PukNgae" <cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/sd-image: remove broken Raspberry Pi ARMv6 images
Date: Tue, 25 Aug 2026 20:46:54 +0000
Message-ID: <556531.patch.819bc7d6aaac@nixpkgs.nixlore.dev>
In-Reply-To: <556531@nixpkgs.nixlore.dev>
References: <556531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556531/commits/819bc7d6aaacb5885885baddf7e5a9586092ed6c
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux-rpi kernel series was removed in NixOS/nixpkgs#564377.
sd-image-raspberrypi.nix still depends on linux_rpi1, so the image
has failed to evaluate since that removal.

Remove the image module, its installer wrapper, and the corresponding
armv6l-linux SD image release job.

Raspberry Pi 1 support, including SD image and installer modules, is
now available in nixos-hardware through NixOS/nixos-hardware#2073.
Users can build images using those modules and the vendor kernel
maintained there.
---
 .../sd-image-raspberrypi-installer.nix        | 10 ----
 .../sd-card/sd-image-raspberrypi.nix          | 52 -------------------
 nixos/release.nix                             |  3 +-
 3 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix
 delete mode 100644 nixos/modules/installer/sd-card/sd-image-raspberrypi.nix

diff --git a/nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix b/nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix
deleted file mode 100644
index 72ec7485b528..000000000000
--- a/nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  imports = [
-    ../../profiles/installation-device.nix
-    ./sd-image-raspberrypi.nix
-  ];
-
-  # the installation media is also the installation target,
-  # so we don't want to provide the installation configuration.nix.
-  installer.cloneConfig = false;
-}
diff --git a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
deleted file mode 100644
index dcb3fcf79ba7..000000000000
--- a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-# To build, use:
-# nix-build nixos -I nixos-config=nixos/modules/installer/sd-card/sd-image-raspberrypi.nix -A config.system.build.sdImage
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-{
-  imports = [
-    ../../profiles/base.nix
-    ./sd-image.nix
-  ];
-
-  boot.loader.grub.enable = false;
-  boot.loader.generic-extlinux-compatible.enable = true;
-
-  boot.consoleLogLevel = lib.mkDefault 7;
-  boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi1;
-
-  sdImage = {
-    populateFirmwareCommands =
-      let
-        configTxt = pkgs.writeText "config.txt" ''
-          # u-boot refuses to start (gets stuck at rainbow polygon) without this,
-          # at least on Raspberry Pi 0.
-          enable_uart=1
-
-          # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
-          # when attempting to show low-voltage or overtemperature warnings.
-          avoid_warnings=1
-
-          [pi0]
-          kernel=u-boot-rpi0.bin
-
-          [pi1]
-          kernel=u-boot-rpi1.bin
-        '';
-      in
-      ''
-        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf *.dtb $NIX_BUILD_TOP/firmware/)
-        cp ${pkgs.ubootRaspberryPiZero}/u-boot.bin firmware/u-boot-rpi0.bin
-        cp ${pkgs.ubootRaspberryPi}/u-boot.bin firmware/u-boot-rpi1.bin
-        cp ${configTxt} firmware/config.txt
-      '';
-    populateRootCommands = ''
-      mkdir -p ./files/boot
-      ${config.boot.loader.generic-extlinux-compatible.populateCmd} -c ${config.system.build.toplevel} -d ./files/boot
-    '';
-  };
-}
diff --git a/nixos/release.nix b/nixos/release.nix
index 58cf13a85da9..f5a42fb6a541 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -245,12 +245,11 @@ rec {
     }
   );
 
-  sd_image = forMatchingSystems [ "armv6l-linux" "armv7l-linux" "aarch64-linux" ] (
+  sd_image = forMatchingSystems [ "armv7l-linux" "aarch64-linux" ] (
     system:
     makeSdImage {
       module =
         {
-          armv6l-linux = ./modules/installer/sd-card/sd-image-raspberrypi-installer.nix;
           armv7l-linux = ./modules/installer/sd-card/sd-image-armv7l-multiplatform-installer.nix;
           aarch64-linux = ./modules/installer/sd-card/sd-image-aarch64-installer.nix;
         }
