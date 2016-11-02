From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] services: ipfs refactoring
Date: Wed, 02 Nov 2016 13:20:42 +0000
Message-ID: <20087.patch.00b9a5441041@nixpkgs.nixlore.dev>
In-Reply-To: <20087@nixpkgs.nixlore.dev>
References: <20087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20087/commits/00b9a5441041768be63bbaaf2a4766dde0eb96a5
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@klandest.in>
---
 .../services/network-filesystems/ipfs.nix     | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
index 08946f16c482..c26a70737033 100644
--- a/nixos/modules/services/network-filesystems/ipfs.nix
+++ b/nixos/modules/services/network-filesystems/ipfs.nix
@@ -7,7 +7,6 @@ let
 
   cfg = config.services.ipfs;
 
-
   ipfsFlags = ''${if cfg.autoMigrate then "--migrate" else ""} ${if cfg.enableGC then "--enable-gc" else ""} ${toString cfg.extraFlags}'';
 
 in
@@ -20,13 +19,7 @@ in
 
     services.ipfs = {
 
-      enable = mkOption {
-        default = false;
-        description = ''
-          Whether to start a daemon for the Interplanetary
-          file system (IPFS).
-        '';
-      };
+      enable = mkEnableOption "Interplanetary File System";
 
       user = mkOption {
         type = types.str;
@@ -47,6 +40,7 @@ in
       };
 
       autoMigrate = mkOption {
+        type = types.bool;
         default = false;
         description = ''
           Whether IPFS should try to migrate the file system automatically.
@@ -54,9 +48,10 @@ in
       };
 
       enableGC = mkOption {
+        type = types.bool;
         default = false;
         description = ''
-          Whether to enable automatic garbadge collection.
+          Whether to enable automatic garbage collection.
         '';
       };
 
@@ -73,18 +68,20 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.ipfs ];
 
-    users.extraUsers = optionalAttrs (cfg.user == "ipfs") singleton {
-      name = "ipfs";
-      group = cfg.group;
-      home = cfg.dataDir;
-      createHome = false;
-      uid = config.ids.uids.ipfs;
-      description = "IPFS daemon user";
+    users.extraUsers = mkIf (cfg.user == "ipfs") {
+      ipfs = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        createHome = false;
+        uid = config.ids.uids.ipfs;
+        description = "IPFS daemon user";
+      };
     };
 
-    users.extraGroups = optionalAttrs (cfg.group == "ipfs") singleton {
-      name = "ipfs";
-      gid = config.ids.gids.ipfs;
+    users.extraGroups = mkIf (cfg.group == "ipfs") {
+      ipfs = {
+        gid = config.ids.gids.ipfs;
+      };
     };
 
     systemd.services.ipfs = {
