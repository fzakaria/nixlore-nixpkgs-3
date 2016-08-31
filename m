From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/59] mongodb test: move to module
Date: Wed, 31 Aug 2016 05:14:50 +0000
Message-ID: <18142.patch.e5242774881e@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/e5242774881e7e49f2513e69a6d8c64ab62a4334
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mongodb.nix  |  4 +++
 .../services/databases/tests/mongodb.nix      | 34 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/mongodb.nix                       | 34 -------------------
 4 files changed, 38 insertions(+), 35 deletions(-)
 create mode 100644 nixos/modules/services/databases/tests/mongodb.nix
 delete mode 100644 nixos/tests/mongodb.nix

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 38e46a0c6ef9..2d65a18c7036 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -131,4 +131,8 @@ in
 
   };
 
+  meta.tests = {
+    mongodb = ./tests/mongodb.nix;
+  };
+
 }
diff --git a/nixos/modules/services/databases/tests/mongodb.nix b/nixos/modules/services/databases/tests/mongodb.nix
new file mode 100644
index 000000000000..438564dee082
--- /dev/null
+++ b/nixos/modules/services/databases/tests/mongodb.nix
@@ -0,0 +1,34 @@
+# This test start mongodb, runs a query using mongo shell
+
+{ pkgs, ...} : let
+  testQuery = pkgs.writeScript "nixtest.js" ''
+    db.greetings.insert({ "greeting": "hello" });
+    print(db.greetings.findOne().greeting);
+  '';
+in {
+  name = "mongodb";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ bluescreen303 offline wkennington cstrahan rvl ];
+  };
+
+  nodes = {
+    one =
+      { config, pkgs, ... }:
+        {
+          services = {
+           mongodb.enable = true;
+           mongodb.extraConfig = ''
+             # Allow starting engine with only a small virtual disk
+             storage.journal.enabled: false
+             storage.mmapv1.smallFiles: true
+           '';
+          };
+        };
+    };
+
+  testScript = ''
+    startAll;
+    $one->waitForUnit("mongodb.service");
+    $one->succeed("mongo nixtest ${testQuery}") =~ /hello/ or die;
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 2ccaddfc5dda..3f928c626538 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -243,7 +243,6 @@ in rec {
   tests.login = callTest tests/login.nix {};
   #tests.logstash = callTest tests/logstash.nix {};
   tests.misc = callTest tests/misc.nix {};
-  tests.mongodb = callTest tests/mongodb.nix {};
   tests.mumble = callTest tests/mumble.nix {};
   tests.nat.firewall = callTest tests/nat.nix { withFirewall = true; };
   tests.nat.standalone = callTest tests/nat.nix { withFirewall = false; };
diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
deleted file mode 100644
index 438564dee082..000000000000
--- a/nixos/tests/mongodb.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-# This test start mongodb, runs a query using mongo shell
-
-{ pkgs, ...} : let
-  testQuery = pkgs.writeScript "nixtest.js" ''
-    db.greetings.insert({ "greeting": "hello" });
-    print(db.greetings.findOne().greeting);
-  '';
-in {
-  name = "mongodb";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ bluescreen303 offline wkennington cstrahan rvl ];
-  };
-
-  nodes = {
-    one =
-      { config, pkgs, ... }:
-        {
-          services = {
-           mongodb.enable = true;
-           mongodb.extraConfig = ''
-             # Allow starting engine with only a small virtual disk
-             storage.journal.enabled: false
-             storage.mmapv1.smallFiles: true
-           '';
-          };
-        };
-    };
-
-  testScript = ''
-    startAll;
-    $one->waitForUnit("mongodb.service");
-    $one->succeed("mongo nixtest ${testQuery}") =~ /hello/ or die;
-  '';
-}
