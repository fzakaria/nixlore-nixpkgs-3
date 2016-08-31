From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/59] etcd test: move to module
Date: Wed, 31 Aug 2016 05:14:23 +0000
Message-ID: <18142.patch.9ad66fe69cb6@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/9ad66fe69cb6fa24978c01651c63bef95f3c8fd4
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etcd.nix       |  4 ++++
 nixos/modules/services/misc/tests/etcd.nix | 27 ++++++++++++++++++++++
 nixos/release.nix                          |  2 +-
 nixos/tests/etcd.nix                       | 27 ----------------------
 4 files changed, 32 insertions(+), 28 deletions(-)
 create mode 100644 nixos/modules/services/misc/tests/etcd.nix
 delete mode 100644 nixos/tests/etcd.nix

diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
index 1de02d76ba0a..a67ec7defecb 100644
--- a/nixos/modules/services/misc/etcd.nix
+++ b/nixos/modules/services/misc/etcd.nix
@@ -195,4 +195,8 @@ in {
       home = cfg.dataDir;
     };
   };
+
+  meta.tests = {
+    etcd = ./tests/etcd.nix;
+  };
 }
diff --git a/nixos/modules/services/misc/tests/etcd.nix b/nixos/modules/services/misc/tests/etcd.nix
new file mode 100644
index 000000000000..0222081e9264
--- /dev/null
+++ b/nixos/modules/services/misc/tests/etcd.nix
@@ -0,0 +1,27 @@
+# This test runs simple etcd node
+
+{ pkgs, ... } : {
+  name = "etcd";
+
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  nodes = {
+    node = { config, pkgs, nodes, ... }: {
+      services.etcd.enable = true;
+    };
+  };
+
+  testScript = ''
+    subtest "should start etcd node", sub {
+      $node->start();
+      $node->waitForUnit("etcd.service");
+    };
+
+    subtest "should write and read some values to etcd", sub {
+      $node->succeed("etcdctl set /foo/bar 'Hello world'");
+      $node->succeed("etcdctl get /foo/bar | grep 'Hello world'");
+    }
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index ddeaa5431c3e..866670611f33 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -260,7 +260,6 @@ in rec {
   tests.chromium = (callSubTests tests/chromium.nix { system = "x86_64-linux"; }).stable;
   tests.dnscrypt-proxy = callTest tests/dnscrypt-proxy.nix { system = "x86_64-linux"; };
   tests.ecryptfs = callTest tests/ecryptfs.nix {};
-  tests.etcd = hydraJob (import tests/etcd.nix { system = "x86_64-linux"; });
   tests.ec2-nixops = hydraJob (import tests/ec2.nix { system = "x86_64-linux"; }).boot-ec2-nixops;
   tests.ec2-config = hydraJob (import tests/ec2.nix { system = "x86_64-linux"; }).boot-ec2-config;
   tests.ferm = callTest tests/ferm.nix {};
@@ -302,6 +301,7 @@ in rec {
     cadvisor = { systems = [ "x86_64-linux" ]; };
     kubernetes = { systems = [ "x86_64-linux" ]; };
     docker = { systems = [ "x86_64-linux" ]; };
+    etcd = { systems = [ "x86_64-linux" ]; };
   };
 
   /* Build a bunch of typical closures so that Hydra can keep track of
diff --git a/nixos/tests/etcd.nix b/nixos/tests/etcd.nix
deleted file mode 100644
index f8a6791a834f..000000000000
--- a/nixos/tests/etcd.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-# This test runs simple etcd node
-
-import ./make-test.nix ({ pkgs, ... } : {
-  name = "etcd";
-
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  nodes = {
-    node = { config, pkgs, nodes, ... }: {
-      services.etcd.enable = true;
-    };
-  };
-
-  testScript = ''
-    subtest "should start etcd node", sub {
-      $node->start();
-      $node->waitForUnit("etcd.service");
-    };
-
-    subtest "should write and read some values to etcd", sub {
-      $node->succeed("etcdctl set /foo/bar 'Hello world'");
-      $node->succeed("etcdctl get /foo/bar | grep 'Hello world'");
-    }
-  '';
-})
