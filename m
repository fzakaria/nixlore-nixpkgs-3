From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] blcr module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:03 +0000
Message-ID: <18526.patch.a39469592ffa@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/a39469592ffab54cf63098f1e0cd6286422b2820
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import mkEnableOption
---
 nixos/modules/programs/blcr.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/blcr.nix b/nixos/modules/programs/blcr.nix
index 804e1d01f12b..4b348bc3276a 100644
--- a/nixos/modules/programs/blcr.nix
+++ b/nixos/modules/programs/blcr.nix
@@ -1,7 +1,7 @@
 { config, lib, ... }:
 
 let
-  inherit (lib) mkOption mkIf;
+  inherit (lib) mkEnableOption mkIf;
   cfg = config.environment.blcr;
   blcrPkg = config.boot.kernelPackages.blcr;
 in
@@ -10,11 +10,7 @@ in
   ###### interface
 
   options = {
-    environment.blcr.enable = mkOption {
-      default = false;
-      description =
-        "Whether to enable support for the BLCR checkpointing tool.";
-    };
+    environment.blcr.enable = mkEnableOption "support for the BLCR checkpointing tool";
   };
 
   ###### implementation
