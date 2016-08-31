From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/59] peerflix test: move to module
Date: Wed, 31 Aug 2016 05:14:12 +0000
Message-ID: <18142.patch.46401645b29c@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/46401645b29c260cee449feb77d4fcbc500c9b03
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/peerflix.nix   |  4 ++++
 .../services/torrent/tests/peerflix.nix       | 23 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/peerflix.nix                      | 23 -------------------
 4 files changed, 27 insertions(+), 24 deletions(-)
 create mode 100644 nixos/modules/services/torrent/tests/peerflix.nix
 delete mode 100644 nixos/tests/peerflix.nix

diff --git a/nixos/modules/services/torrent/peerflix.nix b/nixos/modules/services/torrent/peerflix.nix
index 2e3dd9902d72..c709c8042255 100644
--- a/nixos/modules/services/torrent/peerflix.nix
+++ b/nixos/modules/services/torrent/peerflix.nix
@@ -60,4 +60,8 @@ in {
 
     users.extraUsers.peerflix.uid = config.ids.uids.peerflix;
   };
+
+  meta.tests = {
+    peerflix = ./tests/peerflix.nix;
+  };
 }
diff --git a/nixos/modules/services/torrent/tests/peerflix.nix b/nixos/modules/services/torrent/tests/peerflix.nix
new file mode 100644
index 000000000000..412f9b85db11
--- /dev/null
+++ b/nixos/modules/services/torrent/tests/peerflix.nix
@@ -0,0 +1,23 @@
+# This test runs peerflix and checks if peerflix starts
+
+{ pkgs, ...} : {
+  name = "peerflix";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  nodes = {
+    peerflix =
+      { config, pkgs, ... }:
+        {
+          services.peerflix.enable = true;
+        };
+    };
+
+  testScript = ''
+    startAll;
+
+    $peerflix->waitForUnit("peerflix.service");
+    $peerflix->waitUntilSucceeds("curl localhost:9000");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index dbb6ce559a99..06657a99953a 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -292,7 +292,6 @@ in rec {
   tests.nfs4 = callTest tests/nfs.nix { version = 4; };
   tests.nsd = callTest tests/nsd.nix {};
   #tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
-  tests.peerflix = callTest tests/peerflix.nix {};
   tests.postgresql = callTest tests/postgresql.nix {};
   tests.printing = callTest tests/printing.nix {};
   tests.proxy = callTest tests/proxy.nix {};
diff --git a/nixos/tests/peerflix.nix b/nixos/tests/peerflix.nix
deleted file mode 100644
index eb729f22f913..000000000000
--- a/nixos/tests/peerflix.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# This test runs peerflix and checks if peerflix starts
-
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "peerflix";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  nodes = {
-    peerflix =
-      { config, pkgs, ... }:
-        {
-          services.peerflix.enable = true;
-        };
-    };
-
-  testScript = ''
-    startAll;
-
-    $peerflix->waitForUnit("peerflix.service");
-    $peerflix->waitUntilSucceeds("curl localhost:9000");
-  '';
-})
