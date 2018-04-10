From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/61] nixpkgs: implement new postgresqlPackages infrastructure
Date: Tue, 10 Apr 2018 18:23:35 +0000
Message-ID: <38698.patch.3cbd0b267cc8@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/3cbd0b267cc85a80f50ec2eeba52d3c2772e8fee
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds five new top-level attrsets:

    pkgs.postgresql93Packages
    pkgs.postgresql94Packages
    pkgs.postgresql95Packages
    pkgs.postgresql96Packages
    pkgs.postgresql10Packages

Each of these contains a set of PostgreSQL extensions, built against the
particular specified postgresql package. This makes it far easier for specific
PostgreSQL extensions to be built and used in NixOS modules, and provides an
easier way to test extension builds against multiple versions. For example, we
can now use either:

    pkgs.postgresql96Packages.timescaledb

or

    pkgs.postgresql10Packages.timescaledb

when building and specifying extensions.

By default, the prior top-level attribute names such as 'timescaledb' HAVE NOT
been removed. They will be deprecated in a future commit to encourage people to
move to explicitly-versioned attrsets.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/packages.nix | 65 ++++++++++++++++++
 pkgs/top-level/all-packages.nix          | 85 +++++++++++++-----------
 2 files changed, 111 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/packages.nix

diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
new file mode 100644
index 000000000000..99a2ecf8f2ec
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -0,0 +1,65 @@
+{ pkgs }:
+
+let
+  postgresqlPackages = pkgs.callPackages ./default.nix {};
+
+  makePackageSet = postgresql:
+    let
+      callPackage = p: args: pkgs.callPackage p (args // { inherit postgresql; });
+    in
+    {
+      # Convenience function for end-users to easily build packages against a specific
+      # version.
+      inherit callPackage;
+
+      # Convenience function for top-level attributes that were previously available,
+      # but are deprecated and renamed. TODO FIXME: remove this after 18.09 is released.
+      # see all-packages.nix (in the postgresql section) for more
+      callPackageWithDeprecation = name: p: args:
+        builtins.trace ''
+          The PostgreSQL-related attribute '${name}' is deprecated. Please use the
+          'postgresqlPackages.${name}' attribute instead (to use the default version of
+          PostgreSQL in Nixpkgs), or use 'postgresql<XX>Packages.${name}' for a given
+          version <XX>.
+        '' (callPackage p args);
+
+      # Convenience attribute that exports the postgres derivation used for builds. We
+      # export these from all-packages.nix to consolidate everything here.
+      inherit postgresql;
+
+      # PostgreSQL extensions follow from here.
+
+      cstore_fdw = callPackage ./ext/cstore_fdw.nix {};
+
+      pg_cron = callPackage ./ext/pg_cron.nix {};
+
+      pg_hll = callPackage ./ext/pg_hll.nix {};
+
+      pgjwt = callPackage ./ext/pgjwt.nix {};
+
+      pg_repack = callPackage ./ext/pg_repack.nix {};
+
+      pgroonga = callPackage ./ext/pgroonga.nix {};
+
+      pg_similarity = callPackage ./ext/pg_similarity.nix {};
+
+      pgtap = callPackage ./ext/pgtap.nix {};
+
+      pg_topn = callPackage ./ext/pg_topn.nix {};
+
+      plv8 = callPackage ./ext/plv8.nix {
+        v8 = pkgs.v8_6_x;
+      };
+
+      timescaledb = callPackage ./ext/timescaledb.nix {};
+
+      tsearch_extras = callPackage ./ext/tsearch_extras.nix { };
+    };
+in
+with postgresqlPackages; {
+  postgresql93Packages = makePackageSet postgresql93;
+  postgresql94Packages = makePackageSet postgresql94;
+  postgresql95Packages = makePackageSet postgresql95;
+  postgresql96Packages = makePackageSet postgresql96;
+  postgresql10Packages = makePackageSet postgresql10;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80ba0a8f8759..ca624ead5465 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3034,35 +3034,6 @@ with pkgs;
 
   pgf_graphics = callPackage ../tools/graphics/pgf { };
 
-
-  # postgresql extensions
-
-  cstore_fdw = callPackage ../servers/sql/postgresql/ext/cstore_fdw.nix {};
-
-  pg_cron = callPackage ../servers/sql/postgresql/ext/pg_cron.nix {};
-
-  pg_hll = callPackage ../servers/sql/postgresql/ext/pg_hll.nix {};
-
-  pgjwt = callPackage ../servers/sql/postgresql/ext/pgjwt.nix {};
-
-  pg_repack = callPackage ../servers/sql/postgresql/ext/pg_repack.nix {};
-
-  pgroonga = callPackage ../servers/sql/postgresql/ext/pgroonga.nix {};
-
-  pg_similarity = callPackage ../servers/sql/postgresql/ext/pg_similarity.nix {};
-
-  pgtap = callPackage ../servers/sql/postgresql/ext/pgtap.nix {};
-
-  pg_topn = callPackage ../servers/sql/postgresql/ext/pg_topn.nix {};
-
-  plv8 = callPackage ../servers/sql/postgresql/ext/plv8.nix {
-    v8 = v8_6_x;
-  };
-
-  timescaledb = callPackage ../servers/sql/postgresql/ext/timescaledb.nix {};
-
-  tsearch_extras = callPackage ../servers/sql/postgresql/ext/tsearch_extras.nix { };
-
   pigz = callPackage ../tools/compression/pigz { };
 
   pixz = callPackage ../tools/compression/pixz { };
@@ -13357,24 +13328,62 @@ with pkgs;
     libmemcached = null; # Detection is broken upstream
   };
 
-  postgresql = postgresql96;
+  ## ----- POSTGRESQL -------------------------------------------------------------------
+
+  # all postgresql packages, including extensions
+  inherit (import ../servers/sql/postgresql/packages.nix { inherit pkgs; })
+    postgresql93Packages
+    postgresql94Packages
+    postgresql95Packages
+    postgresql96Packages
+    postgresql10Packages;
+
+  # the default postgres version + package set
+  postgresqlPackages = postgresql96Packages;
+  postgresql         = postgresqlPackages.postgresql;
 
-  inherit (callPackages ../servers/sql/postgresql { })
-    postgresql93
-    postgresql94
-    postgresql95
-    postgresql96
-    postgresql10;
+  # named attributes for non-default versions of postgresql by itself.
+  postgresql93 = postgresql93Packages.postgresql;
+  postgresql94 = postgresql94Packages.postgresql;
+  postgresql95 = postgresql95Packages.postgresql;
+  postgresql96 = postgresql96Packages.postgresql;
+  postgresql10 = postgresql10Packages.postgresql;
 
   # TODO FIXME: this name is a misnomer (see #38616), but might be in use in
   # the wild. leave it for now, but remove this after 18.09 is released; it was
   # already in 18.03 and it's too late for that, so we should keep it around
   # for at least one more release as the 10.x series sees more updates.
   postgresql100 = builtins.trace "The 'postgresql100' attribute was badly misnamed, and is deprecated; use 'postgresql10' instead"
-    postgresql10;
+    postgresql10Packages.postgresql;
+
+  ## -- miscellaneous postgresql-related packages.
 
   postgresql_jdbc = callPackage ../development/java-modules/postgresql_jdbc { };
 
+  psqlodbc = callPackage ../development/libraries/psqlodbc { };
+
+  ## -- deprecated top-level names for extensions. TODO FIXME: remove after 18.09
+
+  pgjwt = postgresqlPackages.callPackageWithDeprecation "pgjwt" ../servers/sql/postgresql/ext/pgjwt.nix {};
+
+  pg_repack = postgresqlPackages.callPackageWithDeprecation "pg_repack" ../servers/sql/postgresql/ext/pg_repack.nix {};
+
+  pgroonga = postgresqlPackages.callPackageWithDeprecation "pgroonga" ../servers/sql/postgresql/ext/pgroonga.nix {};
+
+  pg_similarity = postgresqlPackages.callPackageWithDeprecation "pg_similarity" ../servers/sql/postgresql/ext/pg_similarity.nix {};
+
+  pgtap = postgresqlPackages.callPackageWithDeprecation "pgtap" ../servers/sql/postgresql/ext/pgtap.nix {};
+
+  plv8 = postgresqlPackages.callPackageWithDeprecation "plv8" ../servers/sql/postgresql/ext/plv8.nix {
+    v8 = v8_6_x;
+  };
+
+  timescaledb = postgresqlPackages.callPackageWithDeprecation "timescaledb" ../servers/sql/postgresql/ext/timescaledb.nix {};
+
+  tsearch_extras = postgresqlPackages.callPackageWithDeprecation "tsearch_extras" ../servers/sql/postgresql/ext/tsearch_extras.nix { };
+
+  ## ----- END: POSTGRESQL --------------------------------------------------------------
+
   inherit (callPackage ../servers/monitoring/prometheus {
     buildGoPackage = buildGo110Package;
   })
@@ -13412,8 +13421,6 @@ with pkgs;
   prometheus-varnish-exporter = callPackage ../servers/monitoring/prometheus/varnish-exporter.nix { };
   prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix {  };
 
-  psqlodbc = callPackage ../development/libraries/psqlodbc { };
-
   pure-ftpd = callPackage ../servers/ftp/pure-ftpd { };
 
   pyIRCt = callPackage ../servers/xmpp/pyIRCt {};
