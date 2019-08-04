From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mysql: test the mysql package, not just mariadb
Date: Sun, 04 Aug 2019 15:30:23 +0000
Message-ID: <65954.patch.af17a97d3806@nixpkgs.nixlore.dev>
In-Reply-To: <65954@nixpkgs.nixlore.dev>
References: <65954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65954/commits/af17a97d3806646ae29a978dc7b5af04d5edfbf7
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1faec8249eb74ee7a8a74e52cbffb50386cab25)
---
 nixos/tests/mysql.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
index 1a6117793664..6a9412dbebcf 100644
--- a/nixos/tests/mysql.nix
+++ b/nixos/tests/mysql.nix
@@ -5,20 +5,34 @@ import ./make-test.nix ({ pkgs, ...} : {
   };
 
   nodes = {
-    master =
+    mysql =
       { pkgs, ... }:
 
       {
         services.mysql.enable = true;
         services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
-        services.mysql.package = pkgs.mysql;
+        services.mysql.package = pkgs.mysql57;
       };
+
+    mariadb =
+      { pkgs, ... }:
+
+      {
+        services.mysql.enable = true;
+        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+        services.mysql.package = pkgs.mariadb;
+      };
+
   };
 
   testScript = ''
     startAll;
 
-    $master->waitForUnit("mysql");
-    $master->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
+    $mysql->waitForUnit("mysql");
+    $mysql->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
+    $mysql->shutdown;
+    $mariadb->waitForUnit("mysql");
+    $mariadb->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
+    $mariadb->shutdown;
   '';
 })
