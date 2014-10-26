From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] nixos: iso-image: add Memtest86+ boot entry if enabled in grub
Date: Sun, 26 Oct 2014 20:37:23 +0000
Message-ID: <4678.patch.a7a0cf0f3fe0@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/a7a0cf0f3fe0efd10fb177b863b96740d2d99f84
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index cfa28720a6ec..91a5aa54d945 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -26,7 +26,7 @@ let
   #   * COM32 entries (chainload, reboot, poweroff) are not recognized. They
   #     result in incorrect boot entries.
 
-  isolinuxCfg =
+  baseIsolinuxCfg =
     ''
     SERIAL 0 38400
     TIMEOUT ${builtins.toString syslinuxTimeout}
@@ -42,6 +42,14 @@ let
     INITRD /boot/initrd
     '';
 
+  isolinuxMemtest86Entry = ''
+    LABEL memtest
+    MENU LABEL Memtest86+
+    LINUX /boot/memtest.bin
+  '';
+
+  isolinuxCfg = baseIsolinuxCfg + (if config.boot.loader.grub.memtest86.enable then isolinuxMemtest86Entry else "");
+
   # The efi boot image
   efiDir = pkgs.runCommand "efi-directory" {} ''
     mkdir -p $out/EFI/boot
@@ -283,6 +291,10 @@ in
         { source = "${efiDir}/loader";
           target = "/loader";
         }
+      ] ++ optionals config.boot.loader.grub.memtest86.enable [
+        { source = "${pkgs.memtest86plus}/memtest.bin";
+          target = "/boot/memtest.bin";
+        }
       ];
 
     boot.loader.grub.timeout = 10;
