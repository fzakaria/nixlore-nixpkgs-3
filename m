From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] test: Refactor tests further
Date: Tue, 25 Feb 2020 14:34:34 +0000
Message-ID: <81027.patch.6120236f5801@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/6120236f5801e7548424733901bc2fa89bf69e96
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mongodb.nix | 33 +++++++++++++--------------------
 1 file changed, 13 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index d667f1ce0453..e4d2f0b3a701 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -6,7 +6,7 @@ import ./make-test-python.nix ({ pkgs, ...} : let
     print(db.greetings.findOne().greeting);
   '';
 
-  runTest = mdbPackage: {...}: {
+  mongodbNode = mdbPackage: {...}: {
     services = {
       mongodb.enable = true;
       mongodb.package = mdbPackage;
@@ -24,6 +24,12 @@ import ./make-test-python.nix ({ pkgs, ...} : let
     };
   };
 
+  runTest = node: ''
+         ${node}->start;
+         ${node}->waitForUnit("mongodb.service");
+         ${node}->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
+         ${node}->shutdown;
+  '';
 
 
 in {
@@ -33,25 +39,12 @@ in {
   };
 
   nodes = {
-    v3_4 = runTest pkgs.mongodb-3_4;
-    v3_6 = runTest pkgs.mongodb-3_6;
-    v4_0 = runTest pkgs.mongodb-4_0;
+    v3_4 = mongodbNode pkgs.mongodb-3_4;
+    v3_6 = mongodbNode pkgs.mongodb-3_6;
+    v4_0 = mongodbNode pkgs.mongodb-4_0;
   };
 
-  testScript = ''
-         $v3_4->start;
-         $v3_4->waitForUnit("mongodb.service");
-         $v3_4->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
-         $v3_4->shutdown;
-
-         $v3_6->start;
-         $v3_6->waitForUnit("mongodb.service");
-         $v3_6->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
-         $v3_6->shutdown;
-
-         $v4_0->start;
-         $v4_0->waitForUnit("mongodb.service");
-         $v4_0->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
-         $v4_0->shutdown;
-  '';
+  testScript = runTest "$v3_4" +
+    runTest "$v3_6" +
+    runTest "$v4_0";
 })
