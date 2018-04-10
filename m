From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/61] nixos/tests: touch up PostgreSQL tests, migrate to new module API
Date: Tue, 10 Apr 2018 18:24:14 +0000
Message-ID: <38698.patch.73866e535a6f@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/73866e535a6f5d7991158f29e5445b8f72f9ec8e
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/tests/postgresql.nix | 43 ++++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index f1f09277f342..46dcf75cd361 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -1,9 +1,24 @@
-{ system ? builtins.currentSystem }:
+{ system ? builtins.currentSystem
+}:
+
 with import ../lib/testing.nix { inherit system; };
 with pkgs.lib;
+
 let
-  postgresql-versions = pkgs.callPackages ../../pkgs/servers/sql/postgresql { };
-  test-sql = pkgs.writeText "postgresql-test" ''
+
+  # An attrset containing every version of PostgreSQL, shipped by Nixpkgs.  The
+  # tests are run once for each version.
+  postgresql-versions =
+    # This is an existing attrset containing every supported version...
+    let allPackages = (pkgs.callPackage ../../pkgs/servers/sql/postgresql/packages.nix { }).allPostgresqlPackages;
+    # ... now swizzle the names of the attrset in order to be more user-friendly. This is a bit of a hack;
+    # ideally we would use postgresql.version, but that normally results in something like 'postgresql-10.4'
+    # which is an attribute name that can't be evaluated easily by 'nix-build'
+    in mapAttrs' (name: value: { name = "${builtins.substring 0 12 name}"; inherit value; }) allPackages;
+
+  # Sample SQL script to use. Note: this should work on _every_ available, supported
+  # version of PostgreSQL shipped by Nixpkgs.
+  test-sql = pkgs.writeText "test.sql" ''
     CREATE EXTENSION pgcrypto; -- just to check if lib loading works
     CREATE TABLE sth (
       id int
@@ -16,16 +31,19 @@ let
     CREATE TABLE xmltest ( doc xml );
     INSERT INTO xmltest (doc) VALUES ('<test>ok</test>'); -- check if libxml2 enabled
   '';
-  make-postgresql-test = postgresql-name: postgresql-package: makeTest {
-    name = postgresql-name;
+
+  # Actual test
+  make-test = name: packages: makeTest {
+    inherit name;
+
     meta = with pkgs.stdenv.lib.maintainers; {
-      maintainers = [ zagy ];
+      maintainers = [ thoughtpolice zagy ];
     };
 
     machine = {...}:
       {
-        services.postgresql.package=postgresql-package;
         services.postgresql.enable = true;
+        services.postgresql.packages = packages;
 
         services.postgresqlBackup.enable = true;
         services.postgresqlBackup.databases = [ "postgres" ];
@@ -38,11 +56,14 @@ let
       }
 
       $machine->start;
-      $machine->waitForUnit("postgresql");
+
       # postgresql should be available just after unit start
+      $machine->waitForUnit("postgresql");
       $machine->succeed("cat ${test-sql} | sudo -u postgres psql");
       $machine->shutdown; # make sure that postgresql survive restart (bug #1735)
       sleep(2);
+
+      # run some basic queries against the schema
       $machine->start;
       $machine->waitForUnit("postgresql");
       $machine->fail(check_count("SELECT * FROM sth;", 3));
@@ -55,7 +76,7 @@ let
       $machine->succeed("zcat /var/backup/postgresql/postgres.sql.gz | grep '<test>ok</test>'");
       $machine->shutdown;
     '';
-
   };
-in
-  mapAttrs' (p-name: p-package: {name=p-name; value=make-postgresql-test p-name p-package;}) postgresql-versions
+
+  results = mapAttrs' (name: pkg: { inherit name; value = make-test name pkg; }) postgresql-versions;
+in results
