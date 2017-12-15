From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Manually tested PostgreSQL JDBC
Date: Fri, 15 Dec 2017 01:14:20 +0000
Message-ID: <32688.patch.960a1adca20f@nixpkgs.nixlore.dev>
In-Reply-To: <32688@nixpkgs.nixlore.dev>
References: <32688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32688/commits/960a1adca20fb63ae02af8a01871e0718ae01157
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/liquibase/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
index 3514729ce46e..cd0cf6798329 100644
--- a/pkgs/development/tools/database/liquibase/default.nix
+++ b/pkgs/development/tools/database/liquibase/default.nix
@@ -7,8 +7,8 @@ assert postgresqlSupport -> postgresql_jdbc != null;
 
 with stdenv.lib;
 let
-  extraJars = optional mysqlSupport mysql_jdbc ++
-    optional postgresqlSupport postgresql_jdbc;
+  extraJars = optional mysqlSupport (mysql_jdbc + "/share/java") ++
+    optional postgresqlSupport (postgresql_jdbc + "/m2/org/postgresql/postgresql/*");
 in
 
 stdenv.mkDerivation rec {
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
       # taken from the executable script in the source
       CP="$out/liquibase.jar"
       ${addJars "$out/lib"}
-      ${concatStringsSep "\n" (map (p: addJars "${p}/share/java") extraJars)}
+      ${concatStringsSep "\n" (map (p: addJars "${p}") extraJars)}
 
       ${getBin jre}/bin/java -cp "\$CP" \$JAVA_OPTS \
         liquibase.integration.commandline.Main \''${1+"\$@"}
