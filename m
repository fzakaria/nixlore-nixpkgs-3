From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] postgresql: reorganize package and it's extensions
Date: Mon, 21 Jan 2019 01:26:23 +0000
Message-ID: <54396.patch.869bd97a6ade@nixpkgs.nixlore.dev>
In-Reply-To: <54396@nixpkgs.nixlore.dev>
References: <54396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54396/commits/869bd97a6ade7787051ec0691f95fcbec3022af8
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracts some useful parts of https://github.com/NixOS/nixpkgs/pull/38698,
in particular, it's vision that postgresql plugins should be namespaced.

Original approach had several problems:
- not gonna happen in forseeable future
- did lots of deprecations
- was all-in-one solution, which is hard to sell to nixpkgs
- even that we have postgresqlPackages now, we can't do arbitrary overrides
  to postgresql and plugins. Several required functions were not exported

Here I've fixed all of those problems:
- deprecates nothing (though plugins were moved now into `aliases.nix`)
- this doesn't touch NixOS at all, and doesn't break anything
- hashes for plugins and PGs are not changed (I hope)
- no extra fixes to pg itself
- default PG is not changed
- plugins and PGs are extensible

Last one is the most interesting thing, because it introduces novel way
to manage `XXX withPackages` problem. It is novel, but has got lots of
inspiration from existing approaches:
- python, so we have now `postgresql.pkgs.*`, `postgresql_11.pkgs.*`
  which all contain plugins compiled with correct PG.
- python, so we have now `postgresql.withPackages` as well
- in contrast to python, there are no `postgresql11Packages`, only
  `postgresql_11.pkgs`
- https://github.com/NixOS/nixpkgs/pull/44196, so plugins are referenced starting at self-fixpoint.
  This allows override/add plugins with mere `//` in overlay. This works for
  both `postgresqlPackages` (overrides are applied to all postgresql_xx.pkgs)
  and `postgresql_xx.pkgs` (overrides are specific to this postgresql) sets
- I've made it compatible with proposed mergeable overlays (https://github.com/NixOS/nixpkgs/pull/54266)
  however this PR doesn't depend on it
- last, but not least, `postgresql/default.nix` is now an overlay! This
  replaces previous `callPackages` approach with a modern, extensible concept.
---
 pkgs/servers/sql/postgresql/default.nix | 116 ++++++++++++++++++++----
 pkgs/top-level/aliases.nix              |  16 ++++
 pkgs/top-level/all-packages.nix         |   6 +-
 3 files changed, 119 insertions(+), 19 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 2b22c36e829f..21d0940d7b2a 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -1,14 +1,22 @@
-{ lib, stdenv, glibc, fetchurl, zlib, readline, libossp_uuid, openssl, libxml2, makeWrapper, tzdata, systemd, icu, pkgconfig }:
-
 let
 
-  common = { version, sha256, psqlSchema }:
+  generic =
+      # dependencies
+      { stdenv, lib, fetchurl, makeWrapper
+      , glibc, zlib, readline, openssl, icu, systemd, libossp_uuid
+      , pkgconfig, libxml2, tzdata
+
+      # for extensible postgreql.pkgs
+      , postgresqlPackages, newScope, this
+
+      # source specification
+      , version, sha256, psqlSchema
+    }:
   let
     atLeast = lib.versionAtLeast version;
-
-    # Build with ICU by default on versions that support it
     icuEnabled = atLeast "10";
-  in stdenv.mkDerivation (rec {
+
+  in stdenv.mkDerivation rec {
     name = "postgresql-${version}";
     inherit version;
 
@@ -96,51 +104,127 @@ let
 
     disallowedReferences = [ stdenv.cc ];
 
-    passthru = {
-      inherit readline psqlSchema;
+    passthru = rec {
+      inherit readline psqlSchema version;
+      pkgs = lib.mapAttrs (name: value:
+                if builtins.isAttrs value && builtins.hasAttr "override" value
+                  then value.override { postgresql = this; }
+                  else value)
+                postgresqlPackages;
+      callPackage = newScope (pkgs // { postgresql = this; });
+      withPackages = postgresqlPackages.withPackages this (builtins.removeAttrs pkgs [
+        "withPackages" "__unfix__" "extend"
+      ]);
     };
 
     meta = with lib; {
       homepage    = https://www.postgresql.org;
       description = "A powerful, open source object-relational database system";
       license     = licenses.postgresql;
-      maintainers = with maintainers; [ ocharles thoughtpolice ];
+      maintainers = with maintainers; [ ocharles thoughtpolice danbst ];
       platforms   = platforms.unix;
       knownVulnerabilities = optional (!atLeast "9.4")
         "PostgreSQL versions older than 9.4 are not maintained anymore!";
     };
+  };
+
+in self: super: {
+
+  postgresqlPackages = self.lib.makeExtensible (self_:
+    let this = self // self.postgresqlPackages // {
+      callPackage = self.newScope this;
+    };
+  in {
+    withPackages = postgresql: pkgs: f: self.buildEnv {
+      name = "postgresql-and-plugins-${postgresql.version}";
+      paths = f pkgs ++ [
+          postgresql
+          postgresql.lib
+          postgresql.man   # in case user installs this into environment
+      ];
+      buildInputs = [ self.makeWrapper ];
+
+      # We include /bin to ensure the $out/bin directory is created, which is
+      # needed because we'll be removing the files from that directory in postBuild
+      # below. See #22653
+      pathsToLink = ["/" "/bin"];
+
+      postBuild = ''
+        mkdir -p $out/bin
+        rm $out/bin/{pg_config,postgres,pg_ctl}
+        cp --target-directory=$out/bin ${postgresql}/bin/{postgres,pg_config,pg_ctl}
+        wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
+      '';
+    };
+
+    pg_repack = this.callPackage ./pg_repack { };
+
+    pg_similarity = this.callPackage ./pg_similarity { };
+
+    pgroonga = self.callPackage ./pgroonga { };
+
+    plv8 = this.callPackage ./plv8 {
+      v8 = this.callPackage ../../../development/libraries/v8/plv8_6_x.nix {
+        python = this.python2;
+      };
+    };
+
+    jdbc = this.callPackage ./pgjwt { };
+
+    pgjwt = this.callPackage ./pgjwt { };
+
+    cstore_fdw = this.callPackage ./cstore_fdw { };
+
+    pg_hll = this.callPackage ./pg_hll { };
+
+    pg_cron = this.callPackage ./pg_cron { };
+
+    pg_topn = this.callPackage ./topn { };
+
+    pgtap = this.callPackage ./pgtap { };
+
+    psqlodbc = this.callPackage ./psqlodbc { };
+
+    timescaledb = this.callPackage ./timescaledb { };
+
+    tsearch_extras = this.callPackage ./tsearch_extras { };
   });
 
-in {
+  postgresql = self.postgresql_9_6;
 
-  postgresql_9_4 = common {
+  postgresql_9_4 = self.callPackage generic {
     version = "9.4.20";
     psqlSchema = "9.4";
     sha256 = "0zzqjz5jrn624hzh04drpj6axh30a9k6bgawid6rwk45nbfxicgf";
+    this = self.postgresql_9_4;
   };
 
-  postgresql_9_5 = common {
+  postgresql_9_5 = self.callPackage generic {
     version = "9.5.15";
     psqlSchema = "9.5";
     sha256 = "0i2lylgmsmy2g1ixlvl112fryp7jmrd0i2brk8sxb7vzzpg3znnv";
+    this = self.postgresql_9_5;
   };
 
-  postgresql_9_6 = common {
+  postgresql_9_6 = self.callPackage generic {
     version = "9.6.11";
     psqlSchema = "9.6";
     sha256 = "0c55akrkzqd6p6a8hr0338wk246hl76r9j16p4zn3s51d7f0l99q";
+    this = self.postgresql_9_6;
   };
 
-  postgresql_10 = common {
+  postgresql_10 = self.callPackage generic {
     version = "10.6";
     psqlSchema = "10.0";
     sha256 = "0jv26y3f10svrjxzsgqxg956c86b664azyk2wppzpa5x11pjga38";
+    this = self.postgresql_10;
   };
 
-  postgresql_11 = common {
+  postgresql_11 = self.callPackage generic {
     version = "11.1";
     psqlSchema = "11.1";
     sha256 = "026v0sicsh7avzi45waf8shcbhivyxmi7qgn9fd1x0vl520mx0ch";
+    this = self.postgresql_11;
   };
 
-}
+}
\ No newline at end of file
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e13e9adfa165..72cdf885465f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -240,6 +240,22 @@ mapAliases ({
   postgresql95 = postgresql_9_5;
   postgresql96 = postgresql_9_6;
   postgresql100 = throw "deprecated 2018-10-21: use postgresql_10 instead";
+  # postgresql plugins
+  pgjwt = postgresqlPackages.pgjwt;
+  pg_repack = postgresqlPackages.pg_repack;
+  pgroonga = postgresqlPackages.pgroonga;
+  pg_similarity = postgresqlPackages.pg_similarity;
+  pgtap = postgresqlPackages.pgtap;
+  plv8 = postgresqlPackages.plv8;
+  timescaledb = postgresqlPackages.timescaledb;
+  tsearch_extras = postgresqlPackages.tsearch-extras;
+  postgresql_jdbc = postgresqlPackages.jdbc;
+  cstore_fdw = postgresqlPackages.cstore_fdw;
+  pg_hll = postgresqlPackages.pg_hll;
+  pg_cron = postgresqlPackages.pg_cron;
+  pg_topn = postgresqlPackages.pg_topn;
+  psqlodbc = postgresqlPackages.psqlodbc;
+  # end
   procps-ng = procps; # added 2018-06-08
   prometheus-statsd-bridge = prometheus-statsd-exporter;  # added 2017-08-27
   pulseaudioLight = pulseaudio; # added 2018-04-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b732d930167c..bbcec9df1c70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13933,9 +13933,9 @@ in
 
   timescaledb-parallel-copy = callPackage ../development/tools/database/timescaledb-parallel-copy { };
 
-  postgresql = postgresql_9_6;
-
-  inherit (callPackages ../servers/sql/postgresql { })
+  inherit (import ../servers/sql/postgresql pkgs super)
+    postgresql
+    postgresqlPackages
     postgresql_9_4
     postgresql_9_5
     postgresql_9_6
