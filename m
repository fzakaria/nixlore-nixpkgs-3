From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/writefreely: create random initial admin password
Date: Tue, 22 Dec 2026 20:00:14 +0000
Message-ID: <606097.patch.feb2fa828c3e@nixpkgs.nixlore.dev>
In-Reply-To: <606097@nixpkgs.nixlore.dev>
References: <606097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606097/commits/feb2fa828c3ee7721e9295eca815bd6c437ef19f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaulting to a static well-known admin password is unsafe.
---
 .../modules/services/web-apps/writefreely.nix | 40 ++++++++++---------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index fe7b9ef6f00b..5467178cbe9f 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -156,6 +156,23 @@ let
 
       ${text}
     '';
+
+  createAdmin = optionalString (cfg.admin.name != null) ''
+    if [[ $(query "SELECT COUNT(*) FROM users") == 0 ]]; then
+      ${if cfg.admin.initialPasswordFile != null then ''
+        admin_pass=$(head -n1 ${cfg.admin.initialPasswordFile})
+      '' else ''
+        admin_pass_file=${lib.escapeShellArg "${cfg.stateDir}/initial-admin-pw"}
+        if [[ ! -s "$admin_pass_file" ]]; then
+          umask 0077
+          ${lib.getExe openssl} rand -base64 32 > "$admin_pass_file"
+        fi
+        admin_pass=$(< "$admin_pass_file")
+      ''}
+
+      ${cfg.package}/bin/writefreely -c '${cfg.stateDir}/config.ini' --create-admin ${cfg.admin.name}:$admin_pass
+    fi
+  '';
 in
 {
   options.services.writefreely = {
@@ -291,13 +308,13 @@ in
       };
 
       initialPasswordFile = mkOption {
-        type = types.path;
+        type = with types; nullOr (pathWith { inStore = false; });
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
 
@@ -416,14 +433,6 @@ in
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
@@ -463,13 +472,6 @@ in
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
