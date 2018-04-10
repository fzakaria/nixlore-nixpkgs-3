From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/61] postgresql: add postgresql 11.0 beta2 package
Date: Tue, 10 Apr 2018 18:24:02 +0000
Message-ID: <38698.patch.f30de35e7801@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/f30de35e7801de27bbd14aabd7213c35c5528ac9
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also bars all extensions which currently do not build.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix         | 6 ++++++
 pkgs/servers/sql/postgresql/ext/cstore_fdw.nix  | 4 ++++
 pkgs/servers/sql/postgresql/ext/pg_hll.nix      | 4 ++++
 pkgs/servers/sql/postgresql/ext/pg_partman.nix  | 2 +-
 pkgs/servers/sql/postgresql/ext/pg_repack.nix   | 4 ++++
 pkgs/servers/sql/postgresql/ext/pgroonga.nix    | 5 ++++-
 pkgs/servers/sql/postgresql/ext/plv8.nix        | 5 ++++-
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 2 +-
 pkgs/servers/sql/postgresql/packages.nix        | 1 +
 pkgs/top-level/all-packages.nix                 | 4 +++-
 10 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index a2892bfdac9e..f36f5d2982a0 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -138,4 +138,10 @@ in {
     psqlSchema = "10.0";
     sha256 = "04a07jkvc5s6zgh6jr78149kcjmsxclizsqabjw44ld4j5n633kc";
   };
+
+  postgresql11 = common {
+    version    = "11beta2";
+    psqlSchema = "11.0";
+    sha256     = "0qxlfh1a7bhhamrbs3msk71pny7jxx0c0fs26zlmp7jjn138zqii";
+  };
 }
diff --git a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
index b6b9f3a5650f..28243960848f 100644
--- a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     cp *.control $out/share/extension
   '';
 
+  passthru = {
+    versionCheck = postgresql.compareVersion "11" < 0;
+  };
+
   meta = with stdenv.lib; {
     description = "Columnar storage for PostgreSQL";
     homepage    = https://www.citusdata.com/;
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
index 6c453f6a40c3..5f9cea00f972 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hll.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     cp *.control $out/share/extension
   '';
 
+  passthru = {
+    versionCheck = postgresql.compareVersion "11" < 0;
+  };
+
   meta = with stdenv.lib; {
     description = "HyperLogLog for PostgreSQL";
     homepage    = https://www.citusdata.com/;
diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
index 2b951e6abb6e..29734c3da696 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_partman.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    versionCheck = postgresql.compareVersion "9.4" >= 0;
+    versionCheck = postgresql.compareVersion "9.4" >= 0 && postgresql.compareVersion "11" < 0;
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
index 69fed13a6db6..47ac3b2ac424 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
     install -D lib/{pg_repack--${version}.sql,pg_repack.control} -t $out/share/extension
   '';
 
+  passthru = {
+    versionCheck = postgresql.compareVersion "11" < 0;
+  };
+
   meta = with stdenv.lib; {
     description = "Reorganize tables in PostgreSQL databases with minimal locks";
     longDescription = ''
diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index f4c7bfb1b85f..21f3b03c83b8 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -15,11 +15,14 @@ stdenv.mkDerivation rec {
   makeFlags = [ "HAVE_MSGPACK=1" ];
 
   installPhase = ''
-    mkdir -p $out/bin
     install -D pgroonga.so -t $out/lib/
     install -D ./{pgroonga-*.sql,pgroonga.control} -t $out/share/extension
   '';
 
+  passthru = {
+    versionCheck = postgresql.compareVersion "11" < 0;
+  };
+
   meta = with stdenv.lib; {
     description = "A PostgreSQL extension to use Groonga as the index";
     longDescription = "PGroonga is a PostgreSQL extension to use Groonga as the index. PostgreSQL supports full text search against languages that use only alphabet and digit. It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on. You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.";
diff --git a/pkgs/servers/sql/postgresql/ext/plv8.nix b/pkgs/servers/sql/postgresql/ext/plv8.nix
index 009f65b9d81c..e37ada352a50 100644
--- a/pkgs/servers/sql/postgresql/ext/plv8.nix
+++ b/pkgs/servers/sql/postgresql/ext/plv8.nix
@@ -19,11 +19,14 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
     install -D plv8.so                                         -t $out/lib
     install -D {plls,plcoffee,plv8}{--${version}.sql,.control} -t $out/share/extension
   '';
 
+  passthru = {
+    versionCheck = postgresql.compareVersion "11" < 0;
+  };
+
   meta = with stdenv.lib; {
     description = "PL/v8 - A Procedural Language in JavaScript powered by V8";
     homepage = https://pgxn.org/dist/plv8/;
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 6cb9160625f0..93c68dce7486 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    versionCheck = postgresql.compareVersion "9.6" >= 0;
+    versionCheck = postgresql.compareVersion "9.6" >= 0 && postgresql.compareVersion "11" < 0;
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 005bde3e2940..9da69628d820 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -62,4 +62,5 @@ with postgresqlPackages; {
   postgresql95Packages = makePackageSet postgresql95;
   postgresql96Packages = makePackageSet postgresql96;
   postgresql10Packages = makePackageSet postgresql10;
+  postgresql11Packages = makePackageSet postgresql11;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bcb90e6940ae..2b5222cae64e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13334,7 +13334,8 @@ with pkgs;
     postgresql94Packages
     postgresql95Packages
     postgresql96Packages
-    postgresql10Packages;
+    postgresql10Packages
+    postgresql11Packages;
 
   # the default postgres version + package set
   postgresqlPackages = postgresql10Packages;
@@ -13346,6 +13347,7 @@ with pkgs;
   postgresql95 = postgresql95Packages.postgresql;
   postgresql96 = postgresql96Packages.postgresql;
   postgresql10 = postgresql10Packages.postgresql;
+  postgresql11 = postgresql11Packages.postgresql;
 
   ## -- miscellaneous postgresql-related packages.
 
