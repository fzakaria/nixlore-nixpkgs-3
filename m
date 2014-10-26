From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] Revert "nixos: iso-image: use memtest86 instead of memtest86+"
Date: Sun, 26 Oct 2014 20:37:28 +0000
Message-ID: <4678.patch.dfa2b74a1e49@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/dfa2b74a1e49c6ab4aaefda8ab7d4560f2f182dc
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2cbb4ade050150db199cd49240ec14ea4e4dc9eb.
Revert because memtest86+ works again (see #6593).
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index e92538619282..b5ee55c6116d 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -48,7 +48,7 @@ let
 
   isolinuxMemtest86Entry = ''
     LABEL memtest
-    MENU LABEL Memtest86
+    MENU LABEL Memtest86+
     LINUX /boot/memtest.bin
   '';
 
@@ -297,7 +297,7 @@ in
           target = "/loader";
         }
       ] ++ optionals config.boot.loader.grub.memtest86.enable [
-        { source = "${pkgs.memtest86}/memtest.bin";
+        { source = "${pkgs.memtest86plus}/memtest.bin";
           target = "/boot/memtest.bin";
         }
       ];
