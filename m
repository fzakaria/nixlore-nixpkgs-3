From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mediawiki: add mysql support
Date: Sat, 24 Jan 2015 22:16:56 +0000
Message-ID: <5942.patch.7788d580233d@nixpkgs.nixlore.dev>
In-Reply-To: <5942@nixpkgs.nixlore.dev>
References: <5942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5942/commits/7788d580233dc0878c1e7de11907a2e2a572ef01
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-servers/apache-httpd/mediawiki.nix     | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix b/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix
index c0ed20416397..a908a2479459 100644
--- a/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix
@@ -116,7 +116,7 @@ let
     { buildInputs = [ pkgs.makeWrapper ]; }
     ''
       mkdir -p $out/bin
-      for i in changePassword.php createAndPromote.php userOptions.php edit.php nukePage.php update.php; do
+      for i in changePassword.php createAndPromote.php userOptions.php edit.php nukePage.php update.php runScript.php; do
         makeWrapper ${php}/bin/php $out/bin/mediawiki-${config.id}-$(basename $i .php) \
           --add-flags ${mediawikiRoot}/maintenance/$i
       done
@@ -305,10 +305,10 @@ in
 
   # !!! Need to specify that Apache has a dependency on PostgreSQL!
 
-  startupScript = pkgs.writeScript "mediawiki_startup.sh"
+  startupScript = pkgs.writeScript "mediawiki_startup.sh" ''
     # Initialise the database automagically if we're using a Postgres
     # server on localhost.
-    (optionalString (config.dbType == "postgres" && config.dbServer == "") ''
+    ${optionalString (config.dbType == "postgres" && config.dbServer == "") ''
       if ! ${pkgs.postgresql}/bin/psql -l | grep -q ' ${config.dbName} ' ; then
           ${pkgs.postgresql}/bin/createuser --no-superuser --no-createdb --no-createrole "${config.dbUser}" || true
           ${pkgs.postgresql}/bin/createdb "${config.dbName}" -O "${config.dbUser}"
@@ -318,8 +318,16 @@ in
             echo COMMIT
           ) | ${pkgs.postgresql}/bin/psql -U "${config.dbUser}" "${config.dbName}"
       fi
-      ${php}/bin/php ${mediawikiRoot}/maintenance/update.php
-    '');
+    ''}
+    ${optionalString (config.dbType == "mysql" && config.dbServer == "") ''
+      if ! echo 'show databases;' | ${pkgs.mysql}/bin/mysql | grep -q '${config.dbName}'; then
+        echo "create database ${config.dbName};" | ${pkgs.mysql}/bin/mysql
+        echo "grant index, create, select, insert, update, delete, alter, lock tables on ${config.dbName}.* to '${config.dbUser}'@'localhost' identified by '${config.dbPassword}';" | ${pkgs.mysql}/bin/mysql
+        cat ${mediawikiRoot}/maintenance/tables.sql | ${pkgs.mysql}/bin/mysql '${config.dbName}'
+      fi
+    ''}
+    ${php}/bin/php ${mediawikiRoot}/maintenance/update.php
+  '';
 
   robotsEntries = optionalString (config.articleUrlPrefix != "")
     ''
