From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/61] postgresqlPackages: add new withPackages combinator
Date: Tue, 10 Apr 2018 18:24:06 +0000
Message-ID: <38698.patch.dce94b7a3bcc@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/dce94b7a3bcc2dd2184e7b094e50d1aed3dcb5e3
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

withPackages is like a local version of the services.postgresql.plugins
option: it allows you to build an environment containing PostgreSQL and
all the extensions you desire, by way of attrsets.

For example, the following command will drop you in a Nix shell
containing all the binaries from PostgreSQL 10, including the
TimescaleDB extension as a loadable library:

    $ nix-shell -p \
      'postgresql10Packages.withPackages (p: with p; [ timescaledb ])'

This is primarily useful for running demonstrations or local
experiments, but may also be useful for performing database upgrades (as
you may want pg_dumpall, etc from _newer_ PostgreSQL versions, to run
against your current server).

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../modules/services/databases/postgresql.nix | 20 +---
 pkgs/servers/sql/postgresql/packages.nix      | 98 +++++++++++++------
 2 files changed, 73 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index c2f46d945df0..a0e4b71c1d90 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -11,23 +11,9 @@ let
 
   # see description of extraPlugins
   postgresqlAndPlugins = pg:
-    if plugins == [] then pg
-    else pkgs.buildEnv {
-      name = "postgresql-and-plugins-${pg.version}";
-      paths = [ pg pg.lib ] ++ plugins;
-      # We include /bin to ensure the $out/bin directory is created, which is
-      # needed because we'll be removing the files from that directory in postBuild
-      # below. See #22653
-      pathsToLink = ["/" "/bin"];
-      buildInputs = [ pkgs.makeWrapper ];
-      postBuild =
-        ''
-          mkdir -p $out/bin
-          rm $out/bin/{pg_config,postgres,pg_ctl}
-          cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl}
-          wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
-        '';
-    };
+    # See the note about withPackages in postgresql/packages.nix for more
+    let ps = import ../../../../pkgs/servers/sql/postgresql/packages.nix { inherit pkgs lib; };
+    in ps.withPackages pg plugins;
 
   postgresqlPackage = if (cfg.package != null) then cfg.package else
     cfg.packages.postgresql;
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 94c1ad8c34f9..eea938accc2b 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -7,56 +7,91 @@ let
   # Filter out any versions which fail a version check.
   filterPackages = lib.filterAttrs (_: drv: drv.versionCheck or true);
 
+  # Build an environment containing PostgreSQL, its libraries, and any paths
+  # containing binary-compatible installed plugins.
+  withPackages = postgresql: plugins:
+    if plugins == []
+    then postgresql
+    else pkgs.buildEnv {
+      name = "postgresql-and-plugins-${postgresql.version}";
+      paths = [ postgresql postgresql.lib ] ++ plugins;
+
+      # We include /bin to ensure the $out/bin directory is created, which is
+      # needed because we'll be removing the files from that directory in postBuild
+      # below. See #22653
+      pathsToLink = ["/" "/bin"];
+
+      buildInputs = [ pkgs.makeWrapper ];
+      postBuild = ''
+        mkdir -p $out/bin
+        rm $out/bin/{pg_config,postgres,pg_ctl}
+        cp --target-directory=$out/bin ${postgresql}/bin/{postgres,pg_config,pg_ctl}
+        wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
+      '';
+    };
+
+  # This is the same as above, but a bit more spicy: it takes a postgres
+  # package set and a continuation, which determines which extensions to use in
+  # the resulting environment. This is the analog of the NixOS module's method
+  # for selecting compatible plugins -- incompatible plugins will not exist in
+  # the attrset, resulting in an evaluation error.
+  withPackageSet = ps: k: withPackages ps.postgresql (k ps);
+
   makePackageSet = postgresql:
     let
       stdenv = postgresql.stdenv; # Use the stdenv for the particular version of Postgres
       callPackage = p: args: pkgs.callPackage p (args // { inherit postgresql stdenv; });
-    in
-    filterPackages {
-      # Convenience function for end-users to easily build packages against a specific
-      # version.
-      inherit callPackage;
 
-      # Convenience attribute that exports the postgres derivation used for builds. We
-      # export these from all-packages.nix to consolidate everything here.
-      inherit postgresql;
+      self = filterPackages {
+        # Convenience function for end-users to easily build packages against a specific
+        # version.
+        inherit callPackage;
 
-      # PostgreSQL extensions follow from here.
+        # Convenience function for getting a full PostgreSQL derivation with extensions
+        # for the given version.
+        withPackages = withPackageSet self;
 
-      cstore_fdw = callPackage ./ext/cstore_fdw.nix {};
+        # Convenience attribute that exports the postgres derivation used for builds. We
+        # export these from all-packages.nix to consolidate everything here.
+        inherit postgresql;
 
-      postgis = callPackage ./ext/postgis.nix {};
+        # PostgreSQL extensions follow from here.
 
-      pg_cron = callPackage ./ext/pg_cron.nix {};
+        cstore_fdw = callPackage ./ext/cstore_fdw.nix {};
 
-      pg_hll = callPackage ./ext/pg_hll.nix {};
+        pg_cron = callPackage ./ext/pg_cron.nix {};
 
-      pgjwt = callPackage ./ext/pgjwt.nix {};
+        pg_hll = callPackage ./ext/pg_hll.nix {};
 
-      pg_jobmon = callPackage ./ext/pg_jobmon.nix {};
+        pgjwt = callPackage ./ext/pgjwt.nix {};
 
-      pg_journal = callPackage ./ext/pg_journal.nix {};
+        pg_jobmon = callPackage ./ext/pg_jobmon.nix {};
 
-      pg_partman = callPackage ./ext/pg_partman.nix {};
+        pg_journal = callPackage ./ext/pg_journal.nix {};
 
-      pg_repack = callPackage ./ext/pg_repack.nix {};
+        pg_partman = callPackage ./ext/pg_partman.nix {};
 
-      pgroonga = callPackage ./ext/pgroonga.nix {};
+        pg_repack = callPackage ./ext/pg_repack.nix {};
 
-      pg_similarity = callPackage ./ext/pg_similarity.nix {};
+        pgroonga = callPackage ./ext/pgroonga.nix {};
 
-      pgtap = callPackage ./ext/pgtap.nix {};
+        pg_similarity = callPackage ./ext/pg_similarity.nix {};
 
-      pg_topn = callPackage ./ext/pg_topn.nix {};
+        pgtap = callPackage ./ext/pgtap.nix {};
 
-      plv8 = callPackage ./ext/plv8.nix {
-        v8 = pkgs.v8_6_x;
-      };
+        pg_topn = callPackage ./ext/pg_topn.nix {};
 
-      timescaledb = callPackage ./ext/timescaledb.nix {};
+        plv8 = callPackage ./ext/plv8.nix {
+          v8 = pkgs.v8_6_x;
+        };
 
-      tsearch_extras = callPackage ./ext/tsearch_extras.nix { };
-    };
+        postgis = callPackage ./ext/postgis.nix {};
+
+        timescaledb = callPackage ./ext/timescaledb.nix {};
+
+        tsearch_extras = callPackage ./ext/tsearch_extras.nix { };
+      };
+    in self;
 in
 with postgresqlPackages; {
   postgresql93Packages = makePackageSet postgresql93;
@@ -65,4 +100,11 @@ with postgresqlPackages; {
   postgresql96Packages = makePackageSet postgresql96;
   postgresql10Packages = makePackageSet postgresql10;
   postgresql11Packages = makePackageSet postgresql11;
+
+  # HEADS UP: do NOT export this from the top level of all-packages.nix!
+  # it is only used by the NixOS module for PostgreSQL in order to reduce
+  # some of the duplicated logic needed for withPackages. this should
+  # _only_ be used by postgresql.nix, and nothing more. Do not taunt
+  # Happy Fun Ball.
+  inherit withPackages;
 }
