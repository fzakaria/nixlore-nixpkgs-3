From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/59] influxdb test: move to module
Date: Wed, 31 Aug 2016 05:14:04 +0000
Message-ID: <18142.patch.7104800b9156@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/7104800b9156f47d69f4326f9e355f0fe079f516
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/influxdb.nix |  4 +++
 .../services/databases/tests/influxdb.nix     | 33 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/influxdb.nix                      | 33 -------------------
 4 files changed, 37 insertions(+), 34 deletions(-)
 create mode 100644 nixos/modules/services/databases/tests/influxdb.nix
 delete mode 100644 nixos/tests/influxdb.nix

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index dd88624f406c..da6bf1d9ff8c 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -190,4 +190,8 @@ in
     };
   };
 
+  meta.tests = {
+    influxdb = ./tests/influxdb.nix;
+  };
+
 }
diff --git a/nixos/modules/services/databases/tests/influxdb.nix b/nixos/modules/services/databases/tests/influxdb.nix
new file mode 100644
index 000000000000..caecbb5b04d4
--- /dev/null
+++ b/nixos/modules/services/databases/tests/influxdb.nix
@@ -0,0 +1,33 @@
+# This test runs influxdb and checks if influxdb is up and running
+
+{ pkgs, ...} : {
+  name = "influxdb";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ chaoflow offline ];
+  };
+
+  nodes = {
+    one = { config, pkgs, ... }: {
+      services.influxdb.enable = true;
+    };
+  };
+
+  testScript = ''
+    startAll;
+  
+    $one->waitForUnit("influxdb.service");
+
+    # create database
+    $one->succeed(q~
+      curl -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE test"
+    ~);
+
+    # write some points and run simple query
+    $one->succeed(q~
+      curl -XPOST 'http://localhost:8086/write?db=test' --data-binary 'cpu_load_short,host=server01,region=us-west value=0.64 1434055562000000000'
+    ~);
+    $one->succeed(q~
+      curl -GET 'http://localhost:8086/query' --data-urlencode "db=test" --data-urlencode "q=SELECT \"value\" FROM \"cpu_load_short\" WHERE \"region\"='us-west'"  | grep "0\.64"
+    ~);
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 1a47cbbd3750..50ffb3b64c4b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -271,7 +271,6 @@ in rec {
   #tests.gitlab = callTest tests/gitlab.nix {};
   tests.hibernate = callTest tests/hibernate.nix {};
   tests.installer = callSubTests tests/installer.nix {};
-  tests.influxdb = callTest tests/influxdb.nix {};
   tests.ipv6 = callTest tests/ipv6.nix {};
   tests.jenkins = callTest tests/jenkins.nix {};
   tests.kde4 = callTest tests/kde4.nix {};
diff --git a/nixos/tests/influxdb.nix b/nixos/tests/influxdb.nix
deleted file mode 100644
index ee126091667a..000000000000
--- a/nixos/tests/influxdb.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-# This test runs influxdb and checks if influxdb is up and running
-
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "influxdb";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ chaoflow offline ];
-  };
-
-  nodes = {
-    one = { config, pkgs, ... }: {
-      services.influxdb.enable = true;
-    };
-  };
-
-  testScript = ''
-    startAll;
-  
-    $one->waitForUnit("influxdb.service");
-
-    # create database
-    $one->succeed(q~
-      curl -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE test"
-    ~);
-
-    # write some points and run simple query
-    $one->succeed(q~
-      curl -XPOST 'http://localhost:8086/write?db=test' --data-binary 'cpu_load_short,host=server01,region=us-west value=0.64 1434055562000000000'
-    ~);
-    $one->succeed(q~
-      curl -GET 'http://localhost:8086/query' --data-urlencode "db=test" --data-urlencode "q=SELECT \"value\" FROM \"cpu_load_short\" WHERE \"region\"='us-west'"  | grep "0\.64"
-    ~);
-  '';
-})
