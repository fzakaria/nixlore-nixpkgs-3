From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mysql: add authentication option
Date: Mon, 09 Sep 2019 12:17:00 +0000
Message-ID: <68353.patch.1ce13f5743f1@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353/commits/1ce13f5743f12b5e691e3cb80d792af7fc5d63f5
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an authentication option to be able to create mysql users that do
not authenticate using the unix_socket plugin, since this requires the
username to exist on the host system.
(https://mariadb.com/kb/en/library/authentication-plugin-unix-socket/)
---
 nixos/modules/services/databases/mysql.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index df74cfc9a26b..f5c275da25f8 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -153,6 +153,20 @@ in
                 Name of the user to ensure.
               '';
             };
+          authentication_option = mkOption {
+              type = types.str;
+              default = "socket";
+              description = ''
+                Authentication option to use either socket or password. If password is used password_hash has to be set.
+              '';
+            };
+          password_hash = mkOption {
+              type = types.str;
+              default = "";
+              description = ''
+                Password hash to set for user, default is empty, which means no password.
+              '';
+            };
             ensurePermissions = mkOption {
               type = types.attrsOf types.str;
               default = {};
@@ -406,7 +420,7 @@ in
 
                 ${concatMapStrings (user:
                   ''
-                    ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' IDENTIFIED WITH ${if isMariaDB then "unix_socket" else "auth_socket"};"
+                    ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' ${optionalString  (user.authentication_option == "password") ''IDENTIFIED BY PASSWORD '${user.password_hash}' ''} ${optionalString  (user.authentication_option == "socket") ''IDENTIFIED WITH  ${if isMariaDB then "unix_socket" else "auth_socket"} ''};"
                       ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
                         echo "GRANT ${permission} ON ${database} TO '${user.name}'@'localhost';"
                       '') user.ensurePermissions)}
@@ -423,3 +437,4 @@ in
   };
 
 }
+
