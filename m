From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub: removed orphaned mkOption configurationName
Date: Tue, 26 Aug 2014 08:45:37 +0000
Message-ID: <3796.patch.180bbd29c570@nixpkgs.nixlore.dev>
In-Reply-To: <3796@nixpkgs.nixlore.dev>
References: <3796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3796/commits/180bbd29c570132891080ca6347c3da535215955
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/grub.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 0cc060db8f90..721e8f21cce5 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -86,15 +86,6 @@ in
         '';
       };
 
-      configurationName = mkOption {
-        default = "";
-        example = "Stable 2.6.21";
-        type = types.str;
-        description = ''
-          GRUB entry name instead of default.
-        '';
-      };
-
       extraPrepareConfig = mkOption {
         default = "";
         type = types.lines;
