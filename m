From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] brltty module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:31 +0000
Message-ID: <18526.patch.f5ca06351256@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/f5ca063512560196d222846e49d9b5368ef5809e
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/brltty.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/brltty.nix b/nixos/modules/services/hardware/brltty.nix
index 03e530b2c96d..4cd30f8d5ea7 100644
--- a/nixos/modules/services/hardware/brltty.nix
+++ b/nixos/modules/services/hardware/brltty.nix
@@ -9,11 +9,7 @@ in {
 
   options = {
 
-    services.brltty.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Whether to enable the BRLTTY daemon.";
-    };
+    services.brltty.enable = mkEnableOption "the BRLTTY daemon";
 
   };
 
