From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] nixos: iso-image: use memtest86 instead of memtest86+
Date: Sun, 26 Oct 2014 20:37:27 +0000
Message-ID: <4678.patch.2cbb4ade0501@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/2cbb4ade050150db199cd49240ec14ea4e4dc9eb
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index b5ee55c6116d..e92538619282 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -48,7 +48,7 @@ let
 
   isolinuxMemtest86Entry = ''
     LABEL memtest
-    MENU LABEL Memtest86+
+    MENU LABEL Memtest86
     LINUX /boot/memtest.bin
   '';
 
@@ -297,7 +297,7 @@ in
           target = "/loader";
         }
       ] ++ optionals config.boot.loader.grub.memtest86.enable [
-        { source = "${pkgs.memtest86plus}/memtest.bin";
+        { source = "${pkgs.memtest86}/memtest.bin";
           target = "/boot/memtest.bin";
         }
       ];
