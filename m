From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] test: Run all the mongodb tests in one node
Date: Tue, 25 Feb 2020 14:34:40 +0000
Message-ID: <81027.patch.95f5165d808b@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/95f5165d808b3a00fc67e572b188130149e8ce69
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mongodb.nix | 76 ++++++++++++++++++-----------------------
 1 file changed, 34 insertions(+), 42 deletions(-)

diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index e4d2f0b3a701..dfb23ce6c0db 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -1,50 +1,42 @@
 # This test start mongodb, runs a query using mongo shell
 
-import ./make-test-python.nix ({ pkgs, ...} : let
-  testQuery = pkgs.writeScript "nixtest.js" ''
-    db.greetings.insert({ "greeting": "hello" });
-    print(db.greetings.findOne().greeting);
-  '';
+import ./make-test.nix ({ pkgs, ... }:
+  let
+    testQuery = pkgs.writeScript "nixtest.js" ''
+      db.greetings.insert({ "greeting": "hello" });
+      print(db.greetings.findOne().greeting);
+    '';
 
-  mongodbNode = mdbPackage: {...}: {
-    services = {
-      mongodb.enable = true;
-      mongodb.package = mdbPackage;
-      mongodb.enableAuth = true;
-      mongodb.initialRootPassword = "root";
-      mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
-            db = db.getSiblingDB("nixtest");
-            db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
-      '';
-      mongodb.extraConfig = ''
-            # Allow starting engine with only a small virtual disk
-            storage.journal.enabled: false
-            storage.mmapv1.smallFiles: true
-      '';
-    };
-  };
+    runMongoDBTest = pkg: ''
+      $node->execute("(rm -rf data || true) && mkdir data");
+      $node->execute("${pkg}/bin/mongod --fork --logpath logs --dbpath data");
+      $node->waitForOpenPort(27017);
 
-  runTest = node: ''
-         ${node}->start;
-         ${node}->waitForUnit("mongodb.service");
-         ${node}->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
-         ${node}->shutdown;
-  '';
+      $node->succeed("mongo ${testQuery}") =~ /hello/ or die;
 
+      $node->execute("${pkg}/bin/mongod --shutdown --dbpath data");
+      $node->waitForClosedPort(27017);
+    '';
 
-in {
-  name = "mongodb";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ bluescreen303 offline cstrahan rvl phile314 ];
-  };
+  in {
+    name = "mongodb";
+    meta = with pkgs.stdenv.lib.maintainers; {
+      maintainers = [ bluescreen303 offline cstrahan rvl phile314 ];
+    };
 
-  nodes = {
-    v3_4 = mongodbNode pkgs.mongodb-3_4;
-    v3_6 = mongodbNode pkgs.mongodb-3_6;
-    v4_0 = mongodbNode pkgs.mongodb-4_0;
-  };
+    nodes = {
+      node = {...}: {
+        environment.systemPackages = with pkgs; [
+#          mongodb-3_4
+          mongodb-3_6
+          mongodb-4_0
+        ];
+      };
+    };
 
-  testScript = runTest "$v3_4" +
-    runTest "$v3_6" +
-    runTest "$v4_0";
-})
+    testScript = "$node->start;" 
+#      + runMongoDBTest pkgs.mongodb-3_4
+      + runMongoDBTest pkgs.mongodb-3_6 
+      + runMongoDBTest pkgs.mongodb-4_0
+      + "$node->shutdown;";
+  })
