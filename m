From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/mysql: add mariadb to mysql test
Date: Fri, 17 Aug 2018 06:44:54 +0000
Message-ID: <45199.patch.3892256e7ff8@nixpkgs.nixlore.dev>
In-Reply-To: <45199@nixpkgs.nixlore.dev>
References: <45199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45199/commits/3892256e7ff80f1c5e27730a78c53112b59c9de1
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module already covers mariadb so the mysql test can easily be
used as a vehicle for mariadb.
---
 nixos/release.nix     |  2 +-
 nixos/tests/mysql.nix | 48 ++++++++++++++++++++++++++-----------------
 2 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 1d1f8009f27c..87e8f2ed7d6d 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -348,7 +348,7 @@ in rec {
   tests.mumble = callTest tests/mumble.nix {};
   tests.munin = callTest tests/munin.nix {};
   tests.mutableUsers = callTest tests/mutable-users.nix {};
-  tests.mysql = callTest tests/mysql.nix {};
+  tests.mysql = callSubTests tests/mysql.nix {};
   tests.mysqlBackup = callTest tests/mysql-backup.nix {};
   tests.mysqlReplication = callTest tests/mysql-replication.nix {};
   tests.nat.firewall = callTest tests/nat.nix { withFirewall = true; };
diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
index 7251c4a86499..f2d663a36179 100644
--- a/nixos/tests/mysql.nix
+++ b/nixos/tests/mysql.nix
@@ -1,24 +1,34 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "mysql";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ eelco chaoflow shlevy ];
+{ system ? builtins.currentSystem }:
+with import ../lib/testing.nix { inherit system; };
+let
+  packages = {
+    mysql = pkgs.mysql;
+    mariadb = pkgs.mariadb;
   };
 
-  nodes = {
-    master =
-      { pkgs, ... }:
+  make-mysql-test = package: makeTest {
+    name = "mysql";
+    meta = with pkgs.stdenv.lib.maintainers; {
+      maintainers = [ eelco chaoflow shlevy ];
+    };
 
-      {
-        services.mysql.enable = true;
-        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
-        services.mysql.package = pkgs.mysql;
-      };
-  };
+    nodes = {
+      master =
+        { pkgs, ... }:
+
+        {
+          services.mysql.enable = true;
+          services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+          services.mysql.package = package;
+        };
+    };
 
-  testScript = ''
-    startAll;
+    testScript = ''
+      startAll;
 
-    $master->waitForUnit("mysql");
-    $master->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
-  '';
-})
+      $master->waitForUnit("mysql");
+      $master->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
+    '';
+  };
+in
+  pkgs.lib.mapAttrs' (name: pkg: { inherit name; value = make-mysql-test pkg; }) packages
