From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/writefreely: create random initial admin password
Date: Tue, 22 Dec 2026 20:42:17 +0000
Message-ID: <606123.patch.b82405070fcc@nixpkgs.nixlore.dev>
In-Reply-To: <606123@nixpkgs.nixlore.dev>
References: <606123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606123/commits/b82405070fcc4faed80dc07ecc16f6540d80add6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaulting to a static well-known admin password is unsafe.

Reported-By: Giacomo Di Clerico <giacomodiclerico@gmail.com>
(cherry picked from commit ea2a8cc20bf8b3002840e014e36632e3aec67bbc)
---
 .../modules/services/web-apps/writefreely.nix | 49 ++++++++++++-------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index fe7b9ef6f00b..0c6d5b7f962d 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -156,6 +156,28 @@ let
 
       ${text}
     '';
+
+  createAdmin = optionalString (cfg.admin.name != null) ''
+    if [[ $(query "SELECT COUNT(*) FROM users") == 0 ]]; then
+      ${
+        if cfg.admin.initialPasswordFile != null then
+          ''
+            admin_pass=$(head -n1 ${cfg.admin.initialPasswordFile})
+          ''
+        else
+          ''
+            admin_pass_file=${lib.escapeShellArg "${cfg.stateDir}/initial-admin-pw"}
+            if [[ ! -s "$admin_pass_file" ]]; then
+              umask 0077
+              ${lib.getExe openssl} rand -base64 32 > "$admin_pass_file"
+            fi
+            admin_pass=$(< "$admin_pass_file")
+          ''
+      }
+
+      ${cfg.package}/bin/writefreely -c '${cfg.stateDir}/config.ini' --create-admin ${cfg.admin.name}:$admin_pass
+    fi
+  '';
 in
 {
   options.services.writefreely = {
@@ -291,13 +313,17 @@ in
       };
 
       initialPasswordFile = mkOption {
-        type = types.path;
+        type =
+          with types;
+          nullOr (pathWith {
+            inStore = false;
+          });
+        default = null;
         description = ''
           Path to a file containing the initial password for the admin user.
-          If not provided, the default password will be set to `nixos`.
+          If not provided, a random password will be generated and stored at
+          {file}`/var/lib/writefreely/initial-admin-pw`.
         '';
-        default = pkgs.writeText "default-admin-pass" "nixos";
-        defaultText = "/nix/store/xxx-default-admin-pass";
       };
     };
 
@@ -416,14 +442,6 @@ in
           migrateDatabase = optionalString cfg.database.migrate ''
             ${cfg.package}/bin/writefreely -c '${cfg.stateDir}/config.ini' db migrate
           '';
-
-          createAdmin = optionalString (cfg.admin.name != null) ''
-            if [[ $(query "SELECT COUNT(*) FROM users") == 0 ]]; then
-              admin_pass=$(head -n1 ${cfg.admin.initialPasswordFile})
-
-              ${cfg.package}/bin/writefreely -c '${cfg.stateDir}/config.ini' --create-admin ${cfg.admin.name}:$admin_pass
-            fi
-          '';
         in
         withSqlite ''
           if ! test -f '${settings.database.filename}'; then
@@ -463,13 +481,6 @@ in
           migrateDatabase = optionalString cfg.database.migrate ''
             ${cfg.package}/bin/writefreely -c '${cfg.stateDir}/config.ini' db migrate
           '';
-
-          createAdmin = optionalString (cfg.admin.name != null) ''
-            if [[ $(query 'SELECT COUNT(*) FROM users') == 0 ]]; then
-              admin_pass=$(head -n1 ${cfg.admin.initialPasswordFile})
-              ${cfg.package}/bin/writefreely -c '${cfg.stateDir}/config.ini' --create-admin ${cfg.admin.name}:$admin_pass
-            fi
-          '';
         in
         withMysql ''
           ${updateUser}
