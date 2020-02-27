From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/mysql: add percona-server test
Date: Thu, 27 Feb 2020 00:11:49 +0000
Message-ID: <81151.patch.121d9fcd35b8@nixpkgs.nixlore.dev>
In-Reply-To: <81151@nixpkgs.nixlore.dev>
References: <81151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81151/commits/121d9fcd35b879c232d7178025ebf3645eef7b9d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mysql.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
index 84673181e1a4..7a760d61a91c 100644
--- a/nixos/tests/mysql.nix
+++ b/nixos/tests/mysql.nix
@@ -43,6 +43,24 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         services.mysql.package = pkgs.mysql80;
       };
 
+    percona =
+      { pkgs, ... }:
+
+      {
+        services.mysql.enable = true;
+        services.mysql.initialDatabases = [
+          { name = "testdb"; schema = ./testdb.sql; }
+          { name = "empty_testdb"; }
+        ];
+        # note that using pkgs.writeText here is generally not a good idea,
+        # as it will store the password in world-readable /nix/store ;)
+        services.mysql.initialScript = pkgs.writeText "mysql-init.sql" ''
+          CREATE USER 'passworduser'@'localhost' IDENTIFIED BY 'password123';
+        '';
+        services.mysql.package = pkgs.percona-server56;
+        virtualisation.memorySize = 2048;
+      };
+
     mariadb =
       { pkgs, ... }:
 
@@ -88,6 +106,11 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     # ';' acts as no-op, just check whether login succeeds with the user created from the initialScript
     mysql80.succeed("echo ';' | mysql -u passworduser --password=password123")
 
+    percona.wait_for_unit("mysql")
+    percona.succeed("echo 'use empty_testdb;' | mysql -u root")
+    percona.succeed("echo 'use testdb; select * from tests;' | mysql -u root -N | grep 4")
+    percona.succeed("echo ';' | mysql -u passworduser --password=password123")
+
     mariadb.wait_for_unit("mysql")
     mariadb.succeed(
         "echo 'use testdb; create table tests (test_id INT, PRIMARY KEY (test_id));' | sudo -u testuser mysql -u testuser"
