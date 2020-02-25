From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] test: Refactor tests into common function
Date: Tue, 25 Feb 2020 14:34:33 +0000
Message-ID: <81027.patch.0ad6afcf2c0b@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/0ad6afcf2c0b7fd6f12350ae8bac6d553d3f815f
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mongodb.nix | 70 ++++++++++++-----------------------------
 1 file changed, 20 insertions(+), 50 deletions(-)

diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index 7050f95bc6de..d667f1ce0453 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -5,67 +5,37 @@ import ./make-test-python.nix ({ pkgs, ...} : let
     db.greetings.insert({ "greeting": "hello" });
     print(db.greetings.findOne().greeting);
   '';
-in {
-  name = "mongodb";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ bluescreen303 offline cstrahan rvl phile314 ];
-  };
 
-  nodes = {
-    v3_4 = { ... }:
-    {
-      services = {
-        mongodb.enable = true;
-        mongodb.package = pkgs.mongodb-3_4;
-        mongodb.enableAuth = true;
-        mongodb.initialRootPassword = "root";
-        mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
+  runTest = mdbPackage: {...}: {
+    services = {
+      mongodb.enable = true;
+      mongodb.package = mdbPackage;
+      mongodb.enableAuth = true;
+      mongodb.initialRootPassword = "root";
+      mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
             db = db.getSiblingDB("nixtest");
             db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
-        '';
-        mongodb.extraConfig = ''
+      '';
+      mongodb.extraConfig = ''
             # Allow starting engine with only a small virtual disk
             storage.journal.enabled: false
             storage.mmapv1.smallFiles: true
-        '';
-      };
+      '';
     };
+  };
 
-    v3_6 = { ... }:
-    {
-      services = {
-        mongodb.enable = true;
-        mongodb.package = pkgs.mongodb-3_6;
-        mongodb.enableAuth = true;
-        mongodb.initialRootPassword = "root";
-        mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
-              db = db.getSiblingDB("nixtest");
-              db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
-        '';
-        mongodb.extraConfig = ''
-              storage.journal.enabled: false
-        '';
-      };
-    };
 
-    v4_0 = { ... }:
-    {
-      services = {
-        mongodb.enable = true;
-        mongodb.package = pkgs.mongodb-4_0;
-        mongodb.enableAuth = true;
-        mongodb.initialRootPassword = "root";
-        mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
-              db = db.getSiblingDB("nixtest");
-              db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
-        '';
-        mongodb.extraConfig = ''
-              storage.journal.enabled: false
-        '';
-      };
-    };
 
+in {
+  name = "mongodb";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ bluescreen303 offline cstrahan rvl phile314 ];
+  };
 
+  nodes = {
+    v3_4 = runTest pkgs.mongodb-3_4;
+    v3_6 = runTest pkgs.mongodb-3_6;
+    v4_0 = runTest pkgs.mongodb-4_0;
   };
 
   testScript = ''
