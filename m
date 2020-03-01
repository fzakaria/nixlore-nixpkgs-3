From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/mysql: minor cleanup
Date: Sun, 01 Mar 2020 13:09:48 +0000
Message-ID: <81432.patch.433a183b533f@nixpkgs.nixlore.dev>
In-Reply-To: <81432@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432/commits/433a183b533fe0c7625256eb1634487c4882f0cf
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 64 +++++++++++++++-------
 1 file changed, 45 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index f2da3be6565e..e0573b1676a4 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -44,7 +44,7 @@ in
 
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "mysql" "pidDir" ] "Don't wait for pidfiles, describe dependencies through systemd")
+    (mkRemovedOptionModule [ "services" "mysql" "pidDir" ] "Don't wait for pidfiles, describe dependencies through systemd.")
     (mkRemovedOptionModule [ "services" "mysql" "rootPassword" ] "Use socket authentication or set the password outside of the nix store.")
   ];
 
@@ -59,40 +59,50 @@ in
       package = mkOption {
         type = types.package;
         example = literalExample "pkgs.mysql";
-        description = "
+        description = ''
           Which MySQL derivation to use. MariaDB packages are supported too.
-        ";
+        '';
       };
 
       bind = mkOption {
         type = types.nullOr types.str;
         default = null;
         example = literalExample "0.0.0.0";
-        description = "Address to bind to. The default is to bind to all addresses";
+        description = ''
+          Address to bind to. The default is to bind to all addresses.
+        '';
       };
 
       port = mkOption {
-        type = types.int;
+        type = types.port;
         default = 3306;
-        description = "Port of MySQL";
+        description = ''
+          Port of MySQL.
+        '';
       };
 
       user = mkOption {
         type = types.str;
         default = "mysql";
-        description = "User account under which MySQL runs";
+        description = ''
+          User account under which MySQL runs.
+        '';
       };
 
       group = mkOption {
         type = types.str;
         default = "mysql";
-        description = "Group under which MySQL runs.";
+        description = ''
+          Group under which MySQL runs.
+        '';
       };
 
       dataDir = mkOption {
         type = types.path;
         example = "/var/lib/mysql";
-        description = "Location where MySQL stores its table files";
+        description = ''
+          Location where MySQL stores its table files.
+        '';
       };
 
       configFile = mkOption {
@@ -199,7 +209,9 @@ in
       initialScript = mkOption {
         type = types.nullOr types.path;
         default = null;
-        description = "A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database";
+        description = ''
+          A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database.
+        '';
       };
 
       ensureDatabases = mkOption {
@@ -281,39 +293,53 @@ in
         role = mkOption {
           type = types.enum [ "master" "slave" "none" ];
           default = "none";
-          description = "Role of the MySQL server instance.";
+          description = ''
+            Role of the MySQL server instance.
+          '';
         };
 
         serverId = mkOption {
           type = types.int;
           default = 1;
-          description = "Id of the MySQL server instance. This number must be unique for each instance";
+          description = ''
+            Id of the MySQL server instance. This number must be unique for each instance.
+          '';
         };
 
         masterHost = mkOption {
           type = types.str;
-          description = "Hostname of the MySQL master server";
+          description = ''
+            Hostname of the MySQL master server.
+          '';
         };
 
         slaveHost = mkOption {
           type = types.str;
-          description = "Hostname of the MySQL slave server";
+          description = ''
+            Hostname of the MySQL slave server.
+          '';
         };
 
         masterUser = mkOption {
           type = types.str;
-          description = "Username of the MySQL replication user";
+          description = ''
+            Username of the MySQL replication user.
+          '';
         };
 
         masterPassword = mkOption {
           type = types.str;
-          description = "Password of the MySQL replication user";
+          description = ''
+            Password of the MySQL replication user.
+          '';
         };
 
         masterPort = mkOption {
-          type = types.int;
+          type = types.port;
           default = 3306;
-          description = "Port number on which the MySQL master server runs";
+          description = ''
+            Port number on which the MySQL master server runs.
+          '';
         };
       };
     };
@@ -384,7 +410,7 @@ in
 
       restartTriggers = [ cfg.configFile ];
 
-      unitConfig.RequiresMountsFor = "${cfg.dataDir}";
+      unitConfig.RequiresMountsFor = cfg.dataDir;
 
       path = [
         # Needed for the mysql_install_db command in the preStart script
