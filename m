From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] test: Update MongoDB tests for new pkgs
Date: Tue, 25 Feb 2020 14:34:28 +0000
Message-ID: <81027.patch.3cf824f55c44@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/3cf824f55c445f3bb8bfa22681344b079b84aee5
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now has tests for 3.4, 3.6, 4.0. Has some duplication, but it appears to
work on my machine.
---
 nixos/tests/mongodb.nix | 91 ++++++++++++++++++++++++++++++-----------
 1 file changed, 68 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index 9ebf84eed232..7050f95bc6de 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -12,31 +12,76 @@ in {
   };
 
   nodes = {
-    one =
-      { ... }:
-        {
-          services = {
-           mongodb.enable = true;
-           mongodb.enableAuth = true;
-           mongodb.initialRootPassword = "root";
-           mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
-             db = db.getSiblingDB("nixtest");
-             db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
-           '';
-           mongodb.extraConfig = ''
-             # Allow starting engine with only a small virtual disk
-             storage.journal.enabled: false
-             storage.mmapv1.smallFiles: true
-           '';
-          };
-        };
+    v3_4 = { ... }:
+    {
+      services = {
+        mongodb.enable = true;
+        mongodb.package = pkgs.mongodb-3_4;
+        mongodb.enableAuth = true;
+        mongodb.initialRootPassword = "root";
+        mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
+            db = db.getSiblingDB("nixtest");
+            db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
+        '';
+        mongodb.extraConfig = ''
+            # Allow starting engine with only a small virtual disk
+            storage.journal.enabled: false
+            storage.mmapv1.smallFiles: true
+        '';
+      };
     };
 
+    v3_6 = { ... }:
+    {
+      services = {
+        mongodb.enable = true;
+        mongodb.package = pkgs.mongodb-3_6;
+        mongodb.enableAuth = true;
+        mongodb.initialRootPassword = "root";
+        mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
+              db = db.getSiblingDB("nixtest");
+              db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
+        '';
+        mongodb.extraConfig = ''
+              storage.journal.enabled: false
+        '';
+      };
+    };
+
+    v4_0 = { ... }:
+    {
+      services = {
+        mongodb.enable = true;
+        mongodb.package = pkgs.mongodb-4_0;
+        mongodb.enableAuth = true;
+        mongodb.initialRootPassword = "root";
+        mongodb.initialScript = pkgs.writeText "mongodb_initial.js" ''
+              db = db.getSiblingDB("nixtest");
+              db.createUser({user:"nixtest",pwd:"nixtest",roles:[{role:"readWrite",db:"nixtest"}]});
+        '';
+        mongodb.extraConfig = ''
+              storage.journal.enabled: false
+        '';
+      };
+    };
+
+
+  };
+
   testScript = ''
-    start_all()
-    one.wait_for_unit("mongodb.service")
-    one.succeed(
-        "mongo -u nixtest -p nixtest nixtest ${testQuery} | grep -q hello"
-    )
+         $v3_4->start;
+         $v3_4->waitForUnit("mongodb.service");
+         $v3_4->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
+         $v3_4->shutdown;
+
+         $v3_6->start;
+         $v3_6->waitForUnit("mongodb.service");
+         $v3_6->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
+         $v3_6->shutdown;
+
+         $v4_0->start;
+         $v4_0->waitForUnit("mongodb.service");
+         $v4_0->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
+         $v4_0->shutdown;
   '';
 })
