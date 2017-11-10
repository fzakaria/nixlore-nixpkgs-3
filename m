From: "Tom Macdonald" <ravloony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] move to ensure* functionality
Date: Fri, 10 Nov 2017 10:17:08 +0000
Message-ID: <31475.patch.92aafb852af0@nixpkgs.nixlore.dev>
In-Reply-To: <31475@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475/commits/92aafb852af09ef6ff7196ade7cad7d261bb3784
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/staytus.nix | 35 +++++++++++++------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
index b75163afbeed..0d4ae596d166 100644
--- a/nixos/modules/services/monitoring/staytus.nix
+++ b/nixos/modules/services/monitoring/staytus.nix
@@ -16,7 +16,7 @@ let
       database: ${cfg.databaseName}
       host: ${cfg.databaseHost}
       password: ${cfg.databasePassword}
-      username: ${cfg.databaseUsername}
+      username: ${cfg.username}
       encoding: utf8
   '';
 
@@ -168,10 +168,16 @@ in {
         description = "Database name";
       };
 
-      databaseUsername = mkOption {
+      username = mkOption {
         type = types.str;
         default = "staytus";
-        description = "Database user";
+        description = "user the service will run as, and database user";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "staytus";
+        description = "group the service will run as";
       };
 
       smtpHost = mkOption {
@@ -230,15 +236,23 @@ in {
     ];
 
     users.extraUsers = [
-      { name = "staytus";
-        group = "staytus";
+      { name = cfg.username;
+        group = cfg.group;
         home = cfg.stateDir;
       } ];
 
     users.extraGroups = [
-      { name = "staytus";
+      { name = cfg.group;
       } ];
 
+    services.mysql = mkIf (cfg.databaseHost == "127.0.0.1") {
+      ensureDatabases = [ cfg.databaseName ];
+      ensureUsers = [{
+        name = cfg.username;
+        ensurePermissions = { "${cfg.databaseName}.*" = "ALL PRIVILEGES"; };
+      }];
+    };
+
     systemd.services.staytusjobs = {
       after = [ "network.target" "mysql.service" ];
       wantedBy = [ "multi-user.target" ];
@@ -267,12 +281,13 @@ in {
         ln -sf ${pkgs.writeText "Procfile.local" procfileOptions} ${runDir}/Procfile.options
 
         if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
-          if ! test -e "${cfg.stateDir}/db-created"; then
+          if ! test -e "${cfg.stateDir}/user-granted"; then
 
-            ${pkgs.mysql}/bin/mysql -e 'CREATE DATABASE ${cfg.databaseName};'
-            ${pkgs.mysql}/bin/mysql -e "GRANT ALL ON ${cfg.databaseName}.* TO ${cfg.databaseUsername}@localhost IDENTIFIED BY \"${cfg.databasePassword}\";"
+            echo "Adding user to database"
+            ${pkgs.mysql}/bin/mysql -e "GRANT ALL ON ${cfg.databaseName}.* TO ${cfg.username}@localhost IDENTIFIED BY \"${cfg.databasePassword}\";"
 
-            touch "${cfg.stateDir}/db-created"
+            touch "${cfg.stateDir}/user-granted"
+            chown ${cfg.username}:${cfg.group} "${cfg.stateDir}/user-granted"
           fi
         fi
 
