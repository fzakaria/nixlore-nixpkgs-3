From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] nixos: iso-image: use correct timeout values for syslinux
Date: Sun, 26 Oct 2014 20:37:19 +0000
Message-ID: <4678.patch.0dc14204e137@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/0dc14204e137cfcd498289e775a6ccd04d535e9c
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syslinux uses different values than grub for timeout. It uses 1/10
seconds as its unit and it uses 0 to disable timeouts.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 3cb7a070bf94..8ebe7ade3643 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -7,6 +7,11 @@
 with lib;
 
 let
+  # Timeout in syslinux is in units of 1/10 of a second.
+  # 0 is used to disable timeouts.
+  syslinuxTimeout = max (config.boot.loader.grub.timeout * 10) 1;
+
+  max = x: y: if x > y then x else y;
 
   # The configuration file for syslinux.
 
@@ -23,11 +28,12 @@ let
 
   isolinuxCfg =
     ''
-    TIMEOUT ${builtins.toString config.boot.loader.grub.timeout}
     SERIAL 0 38400
+    TIMEOUT ${builtins.toString syslinuxTimeout}
     UI vesamenu.c32
     MENU TITLE NixOS
     MENU BACKGROUND /isolinux/background.png
+    DEFAULT boot
 
     LABEL boot
     MENU LABEL NixOS ${config.system.nixosVersion} Installer
