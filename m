From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/61] nixpkgs: actually deprecate old postgresql extension names
Date: Tue, 10 Apr 2018 18:23:50 +0000
Message-ID: <38698.patch.44fc8a90b410@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/44fc8a90b4105059ceac337ef58bc54dd227b600
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/packages.nix | 11 ---------
 pkgs/top-level/aliases.nix               | 13 +++++++++++
 pkgs/top-level/all-packages.nix          | 29 ------------------------
 3 files changed, 13 insertions(+), 40 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 44a9cf005d40..b14342396b0e 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -15,17 +15,6 @@ let
       # version.
       inherit callPackage;
 
-      # Convenience function for top-level attributes that were previously available,
-      # but are deprecated and renamed. TODO FIXME: remove this after 18.09 is released.
-      # see all-packages.nix (in the postgresql section) for more
-      callPackageWithDeprecation = name: p: args:
-        builtins.trace ''
-          The PostgreSQL-related attribute '${name}' is deprecated. Please use the
-          'postgresqlPackages.${name}' attribute instead (to use the default version of
-          PostgreSQL in Nixpkgs), or use 'postgresql<XX>Packages.${name}' for a given
-          version <XX>.
-        '' (callPackage p args);
-
       # Convenience attribute that exports the postgres derivation used for builds. We
       # export these from all-packages.nix to consolidate everything here.
       inherit postgresql;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fed02f40134d..9f0b886f5d07 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -214,6 +214,19 @@ mapAliases ({
   pltScheme = racket; # just to be sure
   poppler_qt5 = libsForQt5.poppler;  # added 2015-12-19
   procps-ng = procps; # added 2018-06-08
+
+  # added 2018-04-11, remove after 18.09 release
+  postgresql100 = throw "deprecated: 'postgresql100' was badly misnamed, use 'postgresql10' instead";
+  postgis = throw "deprecated: use 'postgresqlPackages.postgis' instead";
+  pgjwt = throw "deprecated: use 'postgresqlPackages.pgjwt' instead";
+  pg_repack = throw "deprecated: use 'postgresqlPackages.pg_repack' instead";
+  pgroonga = throw "deprecated: use 'postgresqlPackages.pgroonga' instead";
+  pg_similarity = throw "deprecated: use 'postgresqlPackages.pg_similarity' instead";
+  pgtap = throw "deprecated: use 'postgresqlPackages.pgtap' instead";
+  plv8 = throw "deprecated: use 'postgresqlPackages.plv8' instead";
+  timescaledb = throw "deprecated: use 'postgresqlPackages.timescaledb' instead";
+  tsearch_extras = throw "deprecated: use 'postgresqlPackages.tsearch_extras' instead";
+
   prometheus-statsd-bridge = prometheus-statsd-exporter;  # added 2017-08-27
   pulseaudioLight = pulseaudio; # added 2018-04-25
   qca-qt5 = libsForQt5.qca-qt5;  # added 2015-12-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a5b730ffbc8..bcb90e6940ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13347,41 +13347,12 @@ with pkgs;
   postgresql96 = postgresql96Packages.postgresql;
   postgresql10 = postgresql10Packages.postgresql;
 
-  # TODO FIXME: this name is a misnomer (see #38616), but might be in use in
-  # the wild. leave it for now, but remove this after 18.09 is released; it was
-  # already in 18.03 and it's too late for that, so we should keep it around
-  # for at least one more release as the 10.x series sees more updates.
-  postgresql100 = builtins.trace "The 'postgresql100' attribute was badly misnamed, and is deprecated; use 'postgresql10' instead"
-    postgresql10Packages.postgresql;
-
   ## -- miscellaneous postgresql-related packages.
 
   postgresql_jdbc = callPackage ../development/java-modules/postgresql_jdbc { };
 
   psqlodbc = callPackage ../development/libraries/psqlodbc { };
 
-  ## -- deprecated top-level names for extensions. TODO FIXME: remove after 18.09
-
-  postgis = postgresqlPackages.callPackageWithDeprecation "postgis" ../servers/sql/postgresql/ext/postgis.nix {};
-
-  pgjwt = postgresqlPackages.callPackageWithDeprecation "pgjwt" ../servers/sql/postgresql/ext/pgjwt.nix {};
-
-  pg_repack = postgresqlPackages.callPackageWithDeprecation "pg_repack" ../servers/sql/postgresql/ext/pg_repack.nix {};
-
-  pgroonga = postgresqlPackages.callPackageWithDeprecation "pgroonga" ../servers/sql/postgresql/ext/pgroonga.nix {};
-
-  pg_similarity = postgresqlPackages.callPackageWithDeprecation "pg_similarity" ../servers/sql/postgresql/ext/pg_similarity.nix {};
-
-  pgtap = postgresqlPackages.callPackageWithDeprecation "pgtap" ../servers/sql/postgresql/ext/pgtap.nix {};
-
-  plv8 = postgresqlPackages.callPackageWithDeprecation "plv8" ../servers/sql/postgresql/ext/plv8.nix {
-    v8 = v8_6_x;
-  };
-
-  timescaledb = postgresqlPackages.callPackageWithDeprecation "timescaledb" ../servers/sql/postgresql/ext/timescaledb.nix {};
-
-  tsearch_extras = postgresqlPackages.callPackageWithDeprecation "tsearch_extras" ../servers/sql/postgresql/ext/tsearch_extras.nix { };
-
   ## ----- END: POSTGRESQL --------------------------------------------------------------
 
   inherit (callPackage ../servers/monitoring/prometheus {
