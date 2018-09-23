From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] raspberrypi-bootloader: pass initrd to kernel
Date: Sun, 23 Sep 2018 21:00:50 +0000
Message-ID: <47250.patch.f0c016f57852@nixpkgs.nixlore.dev>
In-Reply-To: <47250@nixpkgs.nixlore.dev>
References: <47250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47250/commits/f0c016f57852a1af6a24efa558b2f37d07b6baa9
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is unable to boot using the RPi bootloader (w/o U-Boot) unless the initrd
is configured.
---
 nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 17c09d7c4f60..7e089507ff20 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -38,6 +38,7 @@ let
       kernel=u-boot-rpi.bin
     '' else ''
       kernel=kernel.img
+      initramfs initrd followkernel
     '') + optional (cfg.firmwareConfig != null) cfg.firmwareConfig);
 
 in
