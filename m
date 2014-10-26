From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] nixos: iso-image: removed com32 entries from syslinux menu
Date: Sun, 26 Oct 2014 20:37:16 +0000
Message-ID: <4678.patch.b45acd35a142@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/b45acd35a142f16cca7d759513761d83f9f6363c
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These entries result in incorrect entries when UNetbootin writes
the image to an USB disk.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 1e35a98aab78..137cb553cb54 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -22,19 +22,6 @@ let
     LINUX /boot/bzImage
     APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}
     INITRD /boot/initrd
-
-    LABEL chain
-    MENU LABEL Boot existing OS
-    COM32 chain.c32
-    APPEND hd0 0
-
-    LABEL reboot
-    MENU LABEL Reboot
-    COM32 reboot.c32
-
-    LABEL poweroff
-    MENU LABEL Power Off
-    COM32 poweroff.c32
     '';
 
   # The efi boot image
