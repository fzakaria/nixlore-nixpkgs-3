From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/59] postgis test: move to module
Date: Wed, 31 Aug 2016 05:14:28 +0000
Message-ID: <18142.patch.712bb0187572@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/712bb01875720b30b458bc5cd18dc943688dbcf9
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix |  1 +
 .../services/databases/tests/postgis.nix      | 30 +++++++++++++++++++
 nixos/tests/postgis.nix                       | 30 -------------------
 3 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 nixos/modules/services/databases/tests/postgis.nix
 delete mode 100644 nixos/tests/postgis.nix

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 825e8bd6dceb..7a8a398871c8 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -259,6 +259,7 @@ in
     doc = ./postgresql.xml;
     tests = {
       postgresql = ./tests/postgresql.nix;
+      postgis = ./tests/postgis.nix;
     };
   };
 
diff --git a/nixos/modules/services/databases/tests/postgis.nix b/nixos/modules/services/databases/tests/postgis.nix
new file mode 100644
index 000000000000..0645088e12cd
--- /dev/null
+++ b/nixos/modules/services/databases/tests/postgis.nix
@@ -0,0 +1,30 @@
+{ pkgs, ...} : {
+  name = "postgis";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ lsix ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.postgresql = let mypg = pkgs.postgresql95; in {
+            enable = true;
+            package = mypg;
+            extraPlugins = [ (pkgs.postgis.override { postgresql = mypg; }).v_2_2_1 ];
+            initialScript =  pkgs.writeText "postgresql-init.sql"
+          ''
+          CREATE ROLE postgres WITH superuser login createdb;
+          '';
+          };
+      };
+  };
+
+  testScript = ''
+    startAll;
+    $master->waitForUnit("postgresql");
+    $master->sleep(10); # Hopefully this is long enough!!
+    $master->succeed("sudo -u postgres psql -c 'CREATE EXTENSION postgis;'");
+  '';
+}
diff --git a/nixos/tests/postgis.nix b/nixos/tests/postgis.nix
deleted file mode 100644
index 1dba5c363c09..000000000000
--- a/nixos/tests/postgis.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "postgis";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ lsix ];
-  };
-
-  nodes = {
-    master =
-      { pkgs, config, ... }:
-
-      {
-        services.postgresql = let mypg = pkgs.postgresql95; in {
-            enable = true;
-            package = mypg;
-            extraPlugins = [ (pkgs.postgis.override { postgresql = mypg; }).v_2_2_1 ];
-            initialScript =  pkgs.writeText "postgresql-init.sql"
-          ''
-          CREATE ROLE postgres WITH superuser login createdb;
-          '';
-          };
-      };
-  };
-
-  testScript = ''
-    startAll;
-    $master->waitForUnit("postgresql");
-    $master->sleep(10); # Hopefully this is long enough!!
-    $master->succeed("sudo -u postgres psql -c 'CREATE EXTENSION postgis;'");
-  '';
-})
