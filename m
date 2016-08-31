From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/59] haka test: move to module
Date: Wed, 31 Aug 2016 05:14:36 +0000
Message-ID: <18142.patch.4c1a3e5dcc5a@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/4c1a3e5dcc5a9f9937391388da98a3a474d8a805
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/haka.nix      |  4 ++++
 .../modules/services/security/tests/haka.nix  | 24 +++++++++++++++++++
 nixos/tests/haka.nix                          | 24 -------------------
 3 files changed, 28 insertions(+), 24 deletions(-)
 create mode 100644 nixos/modules/services/security/tests/haka.nix
 delete mode 100644 nixos/tests/haka.nix

diff --git a/nixos/modules/services/security/haka.nix b/nixos/modules/services/security/haka.nix
index f48a79b1f7f1..924dc6e9a835 100644
--- a/nixos/modules/services/security/haka.nix
+++ b/nixos/modules/services/security/haka.nix
@@ -154,4 +154,8 @@ in
       };
     };
   };
+
+  meta.tests = {
+    haka = ./tests/haka.nix;
+  };
 }
diff --git a/nixos/modules/services/security/tests/haka.nix b/nixos/modules/services/security/tests/haka.nix
new file mode 100644
index 000000000000..81f126751202
--- /dev/null
+++ b/nixos/modules/services/security/tests/haka.nix
@@ -0,0 +1,24 @@
+# This test runs haka and probes it with hakactl
+
+{ pkgs, ...} : {
+  name = "haka";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ tvestelind ];
+  };
+
+  nodes = {
+    haka =
+      { config, pkgs, ... }:
+        {
+          services.haka.enable = true;
+        };
+    };
+
+  testScript = ''
+    startAll;
+
+    $haka->waitForUnit("haka.service");
+    $haka->succeed("hakactl status");
+    $haka->succeed("hakactl stop");
+  '';
+}
diff --git a/nixos/tests/haka.nix b/nixos/tests/haka.nix
deleted file mode 100644
index 81f126751202..000000000000
--- a/nixos/tests/haka.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This test runs haka and probes it with hakactl
-
-{ pkgs, ...} : {
-  name = "haka";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ tvestelind ];
-  };
-
-  nodes = {
-    haka =
-      { config, pkgs, ... }:
-        {
-          services.haka.enable = true;
-        };
-    };
-
-  testScript = ''
-    startAll;
-
-    $haka->waitForUnit("haka.service");
-    $haka->succeed("hakactl status");
-    $haka->succeed("hakactl stop");
-  '';
-}
