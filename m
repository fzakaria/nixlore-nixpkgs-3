From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/grub: light grub by default
Date: Fri, 29 Jun 2018 23:27:10 +0000
Message-ID: <42793.patch.75ca70a9398e@nixpkgs.nixlore.dev>
In-Reply-To: <42793@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793/commits/75ca70a9398e7a75bec572727b8f402955b46c5b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the default grub2 package has ZFS enabled and this was the one
that got used for NixOS and it's not being overridden, every NixOS user
gets the ZFS dependencies, even when they're not using ZFS at all.
---
 nixos/modules/system/boot/loader/grub/grub.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 42da65857221..fe7433b9b375 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -9,12 +9,12 @@ let
   efi = config.boot.loader.efi;
 
   realGrub = if cfg.version == 1 then pkgs.grub
-    else if cfg.zfsSupport then pkgs.grub2.override { zfsSupport = true; }
+    else if cfg.zfsSupport then pkgs.grub2_light.override { zfsSupport = true; }
     else if cfg.trustedBoot.enable
          then if cfg.trustedBoot.isHPLaptop
               then pkgs.trustedGrub-for-HP
               else pkgs.trustedGrub
-         else pkgs.grub2;
+         else pkgs.grub2_light;
 
   grub =
     # Don't include GRUB if we're only generating a GRUB menu (e.g.,
