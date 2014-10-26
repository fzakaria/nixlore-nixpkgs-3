From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] nixos: iso-image: make use of grub timeout for gummiboot and syslinux
Date: Sun, 26 Oct 2014 20:37:14 +0000
Message-ID: <4678.patch.7104d3abb2c9@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/7104d3abb2c9c59ab7b0416139bb80cc03c61ff6
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index cc46f3c89c9f..832b984b60f5 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -11,6 +11,7 @@ let
   # The configuration file for syslinux.
   isolinuxCfg =
     ''
+    TIMEOUT ${builtins.toString config.boot.loader.grub.timeout}
     SERIAL 0 38400
     UI vesamenu.c32
     MENU TITLE NixOS
@@ -45,7 +46,7 @@ let
     echo "initrd /boot/initrd" >> $out/loader/entries/nixos-livecd.conf
     echo "options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}" >> $out/loader/entries/nixos-livecd.conf
     echo "default nixos-livecd" > $out/loader/loader.conf
-    echo "timeout 5" >> $out/loader/loader.conf
+    echo "timeout ${builtins.toString config.boot.loader.grub.timeout}" >> $out/loader/loader.conf
   '';
 
   efiImg = pkgs.runCommand "efi-image_eltorito" { buildInputs = [ pkgs.mtools ]; }
@@ -278,6 +279,8 @@ in
         }
       ];
 
+    boot.loader.grub.timeout = 10;
+
     # Create the ISO image.
     system.build.isoImage = import ../../../lib/make-iso9660-image.nix ({
       inherit (pkgs) stdenv perl pathsFromGraph xorriso syslinux;
