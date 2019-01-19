From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] postgresql: redo extensible packages via overlays
Date: Sat, 19 Jan 2019 13:14:51 +0000
Message-ID: <54319.patch.a88af1ce40cd@nixpkgs.nixlore.dev>
In-Reply-To: <54319@nixpkgs.nixlore.dev>
References: <54319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54319/commits/a88af1ce40cdb083efe6de16f42aa223d6d55171
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous approach turned out to be awful. It was impossible to perform
deep override.

This time I didn't invent bycicles and used overlays for subpackages.

Big change is that now overriding `postgresqlPackages` doesn't override
all other package sets. But `postgresqlPackages` are now also available
as an overlay! So you can get that, reorganize whatever you want and then
attach to some postgresql.
---
 pkgs/servers/sql/postgresql/default.nix  | 126 +++++++++--------------
 pkgs/servers/sql/postgresql/packages.nix |  30 ++++++
 pkgs/top-level/aliases.nix               |   4 +-
 pkgs/top-level/all-packages.nix          |   7 +-
 4 files changed, 82 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/packages.nix

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 21d0940d7b2a..0624998e5deb 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -6,8 +6,8 @@ let
       , glibc, zlib, readline, openssl, icu, systemd, libossp_uuid
       , pkgconfig, libxml2, tzdata
 
-      # for extensible postgreql.pkgs
-      , postgresqlPackages, newScope, this
+      # for postgreql.pkgs
+      , this, self, newScope, buildEnv
 
       # source specification
       , version, sha256, psqlSchema
@@ -104,17 +104,20 @@ let
 
     disallowedReferences = [ stdenv.cc ];
 
-    passthru = rec {
+    passthru = {
       inherit readline psqlSchema version;
-      pkgs = lib.mapAttrs (name: value:
-                if builtins.isAttrs value && builtins.hasAttr "override" value
-                  then value.override { postgresql = this; }
-                  else value)
-                postgresqlPackages;
-      callPackage = newScope (pkgs // { postgresql = this; });
-      withPackages = postgresqlPackages.withPackages this (builtins.removeAttrs pkgs [
-        "withPackages" "__unfix__" "extend"
-      ]);
+
+      pkgs = let
+        scope = { postgresql = this; };
+        newSelf = self // scope;
+        newSuper = { callPackage = newScope (scope // this.pkgs); };
+      in import ./packages.nix newSelf newSuper;
+
+      withPackages = postgresqlWithPackages {
+                       inherit makeWrapper buildEnv;
+                       postgresql = this;
+                     }
+                     this.pkgs;
     };
 
     meta = with lib; {
@@ -128,103 +131,68 @@ let
     };
   };
 
-in self: super: {
-
-  postgresqlPackages = self.lib.makeExtensible (self_:
-    let this = self // self.postgresqlPackages // {
-      callPackage = self.newScope this;
-    };
-  in {
-    withPackages = postgresql: pkgs: f: self.buildEnv {
-      name = "postgresql-and-plugins-${postgresql.version}";
-      paths = f pkgs ++ [
-          postgresql
-          postgresql.lib
-          postgresql.man   # in case user installs this into environment
-      ];
-      buildInputs = [ self.makeWrapper ];
-
-      # We include /bin to ensure the $out/bin directory is created, which is
-      # needed because we'll be removing the files from that directory in postBuild
-      # below. See #22653
-      pathsToLink = ["/" "/bin"];
-
-      postBuild = ''
-        mkdir -p $out/bin
-        rm $out/bin/{pg_config,postgres,pg_ctl}
-        cp --target-directory=$out/bin ${postgresql}/bin/{postgres,pg_config,pg_ctl}
-        wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
-      '';
-    };
-
-    pg_repack = this.callPackage ./pg_repack { };
-
-    pg_similarity = this.callPackage ./pg_similarity { };
-
-    pgroonga = self.callPackage ./pgroonga { };
-
-    plv8 = this.callPackage ./plv8 {
-      v8 = this.callPackage ../../../development/libraries/v8/plv8_6_x.nix {
-        python = this.python2;
-      };
-    };
-
-    jdbc = this.callPackage ./pgjwt { };
-
-    pgjwt = this.callPackage ./pgjwt { };
-
-    cstore_fdw = this.callPackage ./cstore_fdw { };
-
-    pg_hll = this.callPackage ./pg_hll { };
-
-    pg_cron = this.callPackage ./pg_cron { };
-
-    pg_topn = this.callPackage ./topn { };
-
-    pgtap = this.callPackage ./pgtap { };
-
-    psqlodbc = this.callPackage ./psqlodbc { };
-
-    timescaledb = this.callPackage ./timescaledb { };
-
-    tsearch_extras = this.callPackage ./tsearch_extras { };
-  });
+  postgresqlWithPackages = { postgresql, makeWrapper, buildEnv }: pkgs: f: buildEnv {
+    name = "postgresql-and-plugins-${postgresql.version}";
+    paths = f pkgs ++ [
+        postgresql
+        postgresql.lib
+        postgresql.man   # in case user installs this into environment
+    ];
+    buildInputs = [ makeWrapper ];
+
+    # We include /bin to ensure the $out/bin directory is created, which is
+    # needed because we'll be removing the files from that directory in postBuild
+    # below. See #22653
+    pathsToLink = ["/" "/bin"];
+
+    postBuild = ''
+      mkdir -p $out/bin
+      rm $out/bin/{pg_config,postgres,pg_ctl}
+      cp --target-directory=$out/bin ${postgresql}/bin/{postgres,pg_config,pg_ctl}
+      wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
+    '';
+  };
 
-  postgresql = self.postgresql_9_6;
+in self: super: {
 
-  postgresql_9_4 = self.callPackage generic {
+  postgresql_9_4 = super.callPackage generic {
     version = "9.4.20";
     psqlSchema = "9.4";
     sha256 = "0zzqjz5jrn624hzh04drpj6axh30a9k6bgawid6rwk45nbfxicgf";
     this = self.postgresql_9_4;
+    inherit self;
   };
 
-  postgresql_9_5 = self.callPackage generic {
+  postgresql_9_5 = super.callPackage generic {
     version = "9.5.15";
     psqlSchema = "9.5";
     sha256 = "0i2lylgmsmy2g1ixlvl112fryp7jmrd0i2brk8sxb7vzzpg3znnv";
     this = self.postgresql_9_5;
+    inherit self;
   };
 
-  postgresql_9_6 = self.callPackage generic {
+  postgresql_9_6 = super.callPackage generic {
     version = "9.6.11";
     psqlSchema = "9.6";
     sha256 = "0c55akrkzqd6p6a8hr0338wk246hl76r9j16p4zn3s51d7f0l99q";
     this = self.postgresql_9_6;
+    inherit self;
   };
 
-  postgresql_10 = self.callPackage generic {
+  postgresql_10 = super.callPackage generic {
     version = "10.6";
     psqlSchema = "10.0";
     sha256 = "0jv26y3f10svrjxzsgqxg956c86b664azyk2wppzpa5x11pjga38";
     this = self.postgresql_10;
+    inherit self;
   };
 
-  postgresql_11 = self.callPackage generic {
+  postgresql_11 = super.callPackage generic {
     version = "11.1";
     psqlSchema = "11.1";
     sha256 = "026v0sicsh7avzi45waf8shcbhivyxmi7qgn9fd1x0vl520mx0ch";
     this = self.postgresql_11;
+    inherit self;
   };
 
 }
\ No newline at end of file
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
new file mode 100644
index 000000000000..d6e86005d27f
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -0,0 +1,30 @@
+self: super: {
+
+    pg_repack = super.callPackage ./pg_repack { };
+
+    pg_similarity = super.callPackage ./pg_similarity { };
+
+    pgroonga = super.callPackage ./pgroonga { };
+
+    plv8 = super.callPackage ./plv8 {
+        v8 = super.callPackage ../../../development/libraries/v8/plv8_6_x.nix {
+            python = self.python2;
+        };
+    };
+
+    pgjwt = super.callPackage ./pgjwt { };
+
+    cstore_fdw = super.callPackage ./cstore_fdw { };
+
+    pg_hll = super.callPackage ./pg_hll { };
+
+    pg_cron = super.callPackage ./pg_cron { };
+
+    pg_topn = super.callPackage ./topn { };
+
+    pgtap = super.callPackage ./pgtap { };
+
+    timescaledb = super.callPackage ./timescaledb { };
+
+    tsearch_extras = super.callPackage ./tsearch_extras { };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 72cdf885465f..fcabdf7c69a8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -248,13 +248,11 @@ mapAliases ({
   pgtap = postgresqlPackages.pgtap;
   plv8 = postgresqlPackages.plv8;
   timescaledb = postgresqlPackages.timescaledb;
-  tsearch_extras = postgresqlPackages.tsearch-extras;
-  postgresql_jdbc = postgresqlPackages.jdbc;
+  tsearch_extras = postgresqlPackages.tsearch_extras;
   cstore_fdw = postgresqlPackages.cstore_fdw;
   pg_hll = postgresqlPackages.pg_hll;
   pg_cron = postgresqlPackages.pg_cron;
   pg_topn = postgresqlPackages.pg_topn;
-  psqlodbc = postgresqlPackages.psqlodbc;
   # end
   procps-ng = procps; # added 2018-06-08
   prometheus-statsd-bridge = prometheus-statsd-exporter;  # added 2017-08-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbcec9df1c70..eb190732a8a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13934,13 +13934,14 @@ in
   timescaledb-parallel-copy = callPackage ../development/tools/database/timescaledb-parallel-copy { };
 
   inherit (import ../servers/sql/postgresql pkgs super)
-    postgresql
-    postgresqlPackages
     postgresql_9_4
     postgresql_9_5
     postgresql_9_6
     postgresql_10
-    postgresql_11;
+    postgresql_11
+  ;
+  postgresql = postgresql_9_6.override { this = postgresql; };
+  postgresqlPackages = recurseIntoAttrs postgresql.pkgs;
 
   postgresql_jdbc = callPackage ../development/java-modules/postgresql_jdbc { };
 
