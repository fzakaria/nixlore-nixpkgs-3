From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/59] riak test: move to module
Date: Wed, 31 Aug 2016 05:14:41 +0000
Message-ID: <18142.patch.eb9f8e44c7c1@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/eb9f8e44c7c1696e29cd8841a2dbe32b954eee82
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/riak.nix     |  4 ++++
 .../modules/services/databases/tests/riak.nix | 21 +++++++++++++++++++
 nixos/tests/riak.nix                          | 21 -------------------
 3 files changed, 25 insertions(+), 21 deletions(-)
 create mode 100644 nixos/modules/services/databases/tests/riak.nix
 delete mode 100644 nixos/tests/riak.nix

diff --git a/nixos/modules/services/databases/riak.nix b/nixos/modules/services/databases/riak.nix
index 4477904f78c6..ae96062d1437 100644
--- a/nixos/modules/services/databases/riak.nix
+++ b/nixos/modules/services/databases/riak.nix
@@ -146,4 +146,8 @@ in
 
   };
 
+  meta.tests = {
+    riak = ./tests/riak.nix;
+  };
+
 }
diff --git a/nixos/modules/services/databases/tests/riak.nix b/nixos/modules/services/databases/tests/riak.nix
new file mode 100644
index 000000000000..f4f3fe63b95e
--- /dev/null
+++ b/nixos/modules/services/databases/tests/riak.nix
@@ -0,0 +1,21 @@
+{ pkgs, ... }: {
+  name = "riak";
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.riak.enable = true;
+        services.riak.package = pkgs.riak;
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->waitForUnit("riak");
+    $master->sleep(20); # Hopefully this is long enough!!
+    $master->succeed("riak ping 2>&1");
+  '';
+}
diff --git a/nixos/tests/riak.nix b/nixos/tests/riak.nix
deleted file mode 100644
index f4f3fe63b95e..000000000000
--- a/nixos/tests/riak.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ pkgs, ... }: {
-  name = "riak";
-
-  nodes = {
-    master =
-      { pkgs, config, ... }:
-
-      {
-        services.riak.enable = true;
-        services.riak.package = pkgs.riak;
-      };
-  };
-
-  testScript = ''
-    startAll;
-
-    $master->waitForUnit("riak");
-    $master->sleep(20); # Hopefully this is long enough!!
-    $master->succeed("riak ping 2>&1");
-  '';
-}
