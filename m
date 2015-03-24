From: "Peter Feigl" <peter.feigl@jku.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql: adding option to create databases and users
Date: Tue, 24 Mar 2015 07:59:34 +0000
Message-ID: <6963.patch.856c0b7a6eee@nixpkgs.nixlore.dev>
In-Reply-To: <6963@nixpkgs.nixlore.dev>
References: <6963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6963/commits/856c0b7a6eee0660fe0dec70da0566df5ef4ae26
X-GitHub-Login: ecraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 05b13492052a..9d857cf5ffe0 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -107,6 +107,13 @@ in
         description = "A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database";
       };
 
+      databases = mkOption {
+        default = [];
+        description = "List of databases that should exist on each startup and users that should have access to it.";
+        example = [ { name = "foodatabase"; users = [ { username = "foouser"; password = "secret"; } ]; } ];
+      };
+
+
       # FIXME: remove this option; it's a really bad idea.
       rootPassword = mkOption {
         default = null;
@@ -160,6 +167,19 @@ in
 
     environment.systemPackages = [mysql];
 
+    system.activationScripts.mysql = ''
+      ${concatMapStrings (database: ''
+        if [ -z "$(${mysql}/bin/mysqlshow | ${pkgs.gnugrep}/bin/grep -E '^\| +${database.name} +\|')" ]
+        then
+          ${mysql}/bin/mysqladmin create "${database.name}"
+        fi
+        ${concatMapStrings (user: ''
+          ## `` are *NONSTANDARD* but work on MYSQL. For other SQL servers, "" should work better
+          echo "GRANT ALL ON \`${database.name}\`.* TO '${user.username}'@localhost IDENTIFIED BY '${user.password}'" | ${mysql}/bin/mysql "${database.name}" ;
+        '') database.users}
+      '') cfg.databases}
+    '';
+
     systemd.services.mysql =
       { description = "MySQL Server";
 
