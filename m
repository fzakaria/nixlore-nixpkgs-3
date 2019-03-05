From: "Alexandre Mazari" <scaroo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zoneminder: fix initial database creation
Date: Tue, 05 Mar 2019 16:03:03 +0000
Message-ID: <56889.patch.028c9b3ed269@nixpkgs.nixlore.dev>
In-Reply-To: <56889@nixpkgs.nixlore.dev>
References: <56889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56889/commits/028c9b3ed26926fd647de3e5dfbe5bc15b0ada02
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move initialDatabases directive from the 'ensureUsers' scope to the correct outer 'mysql' one.
---
 nixos/modules/services/misc/zoneminder.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index ae7de7850d9f..225123b7f1ed 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -205,12 +205,12 @@ in {
 
       mysql = lib.mkIf cfg.database.createLocally {
         ensureDatabases = [ cfg.database.name ];
+        initialDatabases = [{
+          inherit (cfg.database) name; schema = "${pkg}/share/zoneminder/db/zm_create.sql";
+        }];
         ensureUsers = [{
           name = cfg.database.username;
           ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-          initialDatabases = [
-            { inherit (cfg.database) name; schema = "${pkg}/share/zoneminder/db/zm_create.sql"; }
-          ];
         }];
       };
 
