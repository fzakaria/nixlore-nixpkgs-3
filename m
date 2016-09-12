From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] nat module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:17 +0000
Message-ID: <18526.patch.7b0ab9bd40cc@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/7b0ab9bd40cc5f5a2ccb2ced526501e644a85de6
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nat.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
index 9d163e60d5ea..79321b770524 100644
--- a/nixos/modules/services/networking/nat.nix
+++ b/nixos/modules/services/networking/nat.nix
@@ -66,14 +66,7 @@ in
 
   options = {
 
-    networking.nat.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description =
-        ''
-          Whether to enable Network Address Translation (NAT).
-        '';
-    };
+    networking.nat.enable = mkEnableOption "Network Address Translation (NAT)";
 
     networking.nat.internalInterfaces = mkOption {
       type = types.listOf types.str;
