From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] etcd module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:47 +0000
Message-ID: <18526.patch.c7cdd5dcbed9@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/c7cdd5dcbed9ab39a94c771404d283c686c778fa
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index d30cc5fd7e89..c00a49b7a5ad 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -8,11 +8,7 @@ let
 in {
 
   options.services.etcd = {
-    enable = mkOption {
-      description = "Whether to enable etcd.";
-      default = false;
-      type = types.bool;
-    };
+    enable = mkEnableOption "etcd";
 
     name = mkOption {
       description = "Etcd unique node name.";
