From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] influxdb module: add postStart
Date: Fri, 16 Sep 2016 16:44:55 +0000
Message-ID: <18671.patch.b07ce29c17f5@nixpkgs.nixlore.dev>
In-Reply-To: <18671@nixpkgs.nixlore.dev>
References: <18671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18671/commits/b07ce29c17f530d58e4117d6eb172cd4ce1f75b6
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/influxdb.nix | 13 +++++++++----
 nixos/tests/cadvisor.nix                      |  3 ---
 nixos/tests/influxdb.nix                      |  3 ---
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index e2268bd556ef..11ea0e1b6b41 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -66,16 +66,16 @@ let
       enabled = false;
     }];
 
-    collectd = {
+    collectd = [{
       enabled = false;
       typesdb = "${pkgs.collectd}/share/collectd/types.db";
       database = "collectd_db";
       port = 25826;
-    };
+    }];
 
-    opentsdb = {
+    opentsdb = [{
       enabled = false;
-    };
+    }];
 
     continuous_queries = {
       enabled = true;
@@ -171,6 +171,11 @@ in
         mkdir -m 0770 -p ${cfg.dataDir}
         if [ "$(id -u)" = 0 ]; then chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}; fi
       '';
+      postStart = mkBefore ''
+        until ${pkgs.curl.bin}/bin/curl -s -o /dev/null 'http://127.0.0.1${toString configOptions.http.bind-address}'/ping; do
+          sleep 1;
+        done
+      '';
     };
 
     users.extraUsers = optional (cfg.user == "influxdb") {
diff --git a/nixos/tests/cadvisor.nix b/nixos/tests/cadvisor.nix
index 3a887514773a..f0083ab18e45 100644
--- a/nixos/tests/cadvisor.nix
+++ b/nixos/tests/cadvisor.nix
@@ -24,9 +24,6 @@ import ./make-test.nix ({ pkgs, ... } : {
 
       $influxdb->waitForUnit("influxdb.service");
 
-      # Wait until influxdb admin interface is available
-      $influxdb->waitUntilSucceeds("curl -f 127.0.0.1:8083");
-
       # create influxdb database
       $influxdb->succeed(q~
         curl -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE root"
diff --git a/nixos/tests/influxdb.nix b/nixos/tests/influxdb.nix
index aca2189716a4..ee126091667a 100644
--- a/nixos/tests/influxdb.nix
+++ b/nixos/tests/influxdb.nix
@@ -17,9 +17,6 @@ import ./make-test.nix ({ pkgs, ...} : {
   
     $one->waitForUnit("influxdb.service");
 
-    # Check if admin interface is avalible
-    $one->waitUntilSucceeds("curl -f 127.0.0.1:8083");
-
     # create database
     $one->succeed(q~
       curl -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE test"
