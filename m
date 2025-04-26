From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/firefly-pico: add tests
Date: Sat, 26 Apr 2025 13:46:01 +0000
Message-ID: <402036.patch.ab0717b0325b@nixpkgs.nixlore.dev>
In-Reply-To: <402036@nixpkgs.nixlore.dev>
References: <402036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402036/commits/ab0717b0325b39b992ea84e6102318765ca22bb6
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                |   1 +
 nixos/tests/firefly-pico.nix             | 117 +++++++++++++++++++++++
 pkgs/by-name/fi/firefly-pico/package.nix |   2 +
 3 files changed, 120 insertions(+)
 create mode 100644 nixos/tests/firefly-pico.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 529b59d807d0..bb41d1fd8d50 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -660,6 +660,7 @@ in
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
   firefly-iii = runTest ./firefly-iii.nix;
   firefly-iii-data-importer = runTest ./firefly-iii-data-importer.nix;
+  firefly-pico = runTest ./firefly-pico.nix;
   firefox = runTest {
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox;
diff --git a/nixos/tests/firefly-pico.nix b/nixos/tests/firefly-pico.nix
new file mode 100644
index 000000000000..376938f3d818
--- /dev/null
+++ b/nixos/tests/firefly-pico.nix
@@ -0,0 +1,117 @@
+{ lib, ... }:
+
+let
+  db-pass = "Test2Test2";
+  app-key = "TestTestTestTestTestTestTestTest";
+in
+{
+  name = "firefly-pico";
+  meta.maintainers = [ lib.maintainers.patrickdag ];
+
+  nodes.fireflySqlite =
+    { config, ... }:
+    {
+      environment.etc = {
+        "firefly-pico-appkey".text = app-key;
+      };
+      services.firefly-pico = {
+        enable = true;
+        enableNginx = true;
+        settings = {
+          APP_KEY_FILE = "/etc/firefly-iii-appkey";
+          LOG_CHANNEL = "stdout";
+          FIREFLY_URL = "localhost";
+        };
+      };
+    };
+
+  nodes.fireflyPostgresql =
+    { config, pkgs, ... }:
+    {
+      environment.etc = {
+        "firefly-pico-appkey".text = app-key;
+        "postgres-pass".text = db-pass;
+      };
+      services.firefly-pico = {
+        enable = true;
+        enableNginx = true;
+        settings = {
+          APP_KEY_FILE = "/etc/firefly-pico-appkey";
+          LOG_CHANNEL = "stdout";
+          SITE_OWNER = "mail@example.com";
+          DB_CONNECTION = "pgsql";
+          DB_DATABASE = "firefly";
+          DB_USERNAME = "firefly";
+          DB_PASSWORD_FILE = "/etc/postgres-pass";
+          PGSQL_SCHEMA = "firefly";
+          FIREFLY_URL = "localhost";
+        };
+      };
+
+      services.postgresql = {
+        enable = true;
+        package = pkgs.postgresql_16;
+        authentication = ''
+          local all postgres peer
+          local firefly firefly password
+        '';
+        initialScript = pkgs.writeText "firefly-init.sql" ''
+          CREATE USER "firefly" WITH LOGIN PASSWORD '${db-pass}';
+          CREATE DATABASE "firefly" WITH OWNER "firefly";
+          \c firefly
+          CREATE SCHEMA AUTHORIZATION firefly;
+        '';
+      };
+    };
+
+  nodes.fireflyMysql =
+    { config, pkgs, ... }:
+    {
+      environment.etc = {
+        "firefly-pico-appkey".text = app-key;
+        "mysql-pass".text = db-pass;
+      };
+      services.firefly-pico = {
+        enable = true;
+        enableNginx = true;
+        settings = {
+          APP_KEY_FILE = "/etc/firefly-pico-appkey";
+          LOG_CHANNEL = "stdout";
+          DB_CONNECTION = "mysql";
+          DB_DATABASE = "firefly";
+          DB_USERNAME = "firefly";
+          DB_PASSWORD_FILE = "/etc/mysql-pass";
+          DB_SOCKET = "/run/mysqld/mysqld.sock";
+          FIREFLY_URL = "localhost";
+        };
+      };
+
+      services.mysql = {
+        enable = true;
+        package = pkgs.mariadb;
+        initialScript = pkgs.writeText "firefly-init.sql" ''
+          create database firefly DEFAULT CHARACTER SET utf8mb4;
+          create user 'firefly'@'localhost' identified by '${db-pass}';
+          grant all on firefly.* to 'firefly'@'localhost';
+        '';
+        settings.mysqld.character-set-server = "utf8mb4";
+      };
+    };
+
+  testScript = ''
+    fireflySqlite.wait_for_unit("phpfpm-firefly-pico.service")
+    fireflySqlite.wait_for_unit("nginx.service")
+    fireflySqlite.succeed("curl -fvvv -Ls http://localhost/ | grep 'Pico'")
+    fireflySqlite.succeed("curl -fvvv -Ls http://localhost/api/test | grep 'Test!'")
+    fireflyPostgresql.wait_for_unit("phpfpm-firefly-pico.service")
+    fireflyPostgresql.wait_for_unit("nginx.service")
+    fireflyPostgresql.wait_for_unit("postgresql.service")
+    fireflyPostgresql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Pico'")
+    fireflyPostgresql.succeed("curl -fvvv -Ls http://localhost/api/test | grep 'Test!'")
+    fireflyMysql.wait_for_unit("phpfpm-firefly-pico.service")
+    fireflyMysql.wait_for_unit("nginx.service")
+    fireflyMysql.wait_for_unit("mysql.service")
+    fireflyMysql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Pico'")
+    fireflyMysql.succeed("curl -fvvv -Ls http://localhost/api/test | grep 'Test!'")
+  '';
+}
diff --git a/pkgs/by-name/fi/firefly-pico/package.nix b/pkgs/by-name/fi/firefly-pico/package.nix
index a994c7cdbffd..a6841bd2be26 100644
--- a/pkgs/by-name/fi/firefly-pico/package.nix
+++ b/pkgs/by-name/fi/firefly-pico/package.nix
@@ -5,6 +5,7 @@
   nodejs,
   callPackage,
   php84,
+  nixosTests,
   nix-update-script,
   dataDir ? "/var/lib/firefly-pico",
 }:
@@ -45,6 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     phpPackage = php84;
+    tests = nixosTests.firefly-pico;
     updateScript = nix-update-script { };
     frontend = callPackage ./frontend.nix {
       inherit (finalAttrs)
