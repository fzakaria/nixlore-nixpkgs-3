From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Updates JDBC for real
Date: Fri, 15 Dec 2017 01:14:19 +0000
Message-ID: <32688.patch.495516f107e6@nixpkgs.nixlore.dev>
In-Reply-To: <32688@nixpkgs.nixlore.dev>
References: <32688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32688/commits/495516f107e69a6f5eebb5427d9af17745219341
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/liquibase/default.nix      |  8 ++---
 pkgs/servers/sql/postgresql/jdbc/default.nix  | 34 ++++---------------
 pkgs/top-level/all-packages.nix               |  4 ++-
 3 files changed, 13 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
index 09f1442b3180..3514729ce46e 100644
--- a/pkgs/development/tools/database/liquibase/default.nix
+++ b/pkgs/development/tools/database/liquibase/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchurl, writeText, jre, makeWrapper, fetchMavenArtifact
+{ stdenv, fetchurl, jre, makeWrapper
 , mysqlSupport ? true, mysql_jdbc ? null
-, postgresSupport ? true, postgresql_jdbc ? null }:
+, postgresqlSupport ? true, postgresql_jdbc ? null }:
 
 assert mysqlSupport -> mysql_jdbc != null;
-assert postgresSupport -> postgresql_jdbc != null;
+assert postgresqlSupport -> postgresql_jdbc != null;
 
 with stdenv.lib;
 let
   extraJars = optional mysqlSupport mysql_jdbc ++
-    optional postgresSupport postgresql_jdbc;
+    optional postgresqlSupport postgresql_jdbc;
 in
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/servers/sql/postgresql/jdbc/default.nix b/pkgs/servers/sql/postgresql/jdbc/default.nix
index 39b574ae96d1..7c1872b02abe 100644
--- a/pkgs/servers/sql/postgresql/jdbc/default.nix
+++ b/pkgs/servers/sql/postgresql/jdbc/default.nix
@@ -1,29 +1,7 @@
-{ stdenv, fetchurl, ant, jdk }:
-
-let version = "9.3-1100"; in
-
-stdenv.mkDerivation rec {
-  name = "postgresql-jdbc-${version}";
-
-  src = fetchurl {
-    url = "http://jdbc.postgresql.org/download/postgresql-jdbc-${version}.src.tar.gz";
-    sha256 = "0mbdzhzg4ws0i7ps98rg0q5n68lsrdm2klj7y7skaix0rpa57gp6";
-  };
-
-  buildInputs = [ ant jdk ];
-
-  buildPhase = "ant";
-
-  installPhase =
-    ''
-      mkdir -p $out/share/java
-      cp jars/*.jar $out/share/java
-    '';
-
-  meta = with stdenv.lib; {
-    homepage = https://jdbc.postgresql.org/;
-    description = "JDBC driver for PostgreSQL allowing Java programs to connect to a PostgreSQL database";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-  };
+{ fetchMaven }:
+fetchMaven {
+  version = "42.1.4";
+  artifactId= "postgresql";
+  groupId= "org.postgresql";
+  sha512 = "0kr43jxaf9sslsdzgmy1g50js2jqrz9sg7wfr6d4q2dh94817bvmj1l4lnvp81r4caazpsx9v4wbcxv0ppzw231c8fzycd346jfw59c";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e7a56bd75da..6b0a528169dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11974,7 +11974,9 @@ with pkgs;
     postgresql96
     postgresql100;
 
-  postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
+    postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc {
+      fetchMaven = callPackage ../development/java-modules/m2install.nix { };
+    };
 
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
   prometheus = callPackage ../servers/monitoring/prometheus { };
