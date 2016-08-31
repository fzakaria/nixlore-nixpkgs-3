From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/59] docker test: move to module
Date: Wed, 31 Aug 2016 05:14:22 +0000
Message-ID: <18142.patch.ed99e4966921@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/ed99e4966921155f65c960cafed08c34c007483e
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix       |  4 +++
 nixos/modules/virtualisation/tests/docker.nix | 26 +++++++++++++++++++
 nixos/release.nix                             |  3 +--
 nixos/tests/docker.nix                        | 26 -------------------
 4 files changed, 31 insertions(+), 28 deletions(-)
 create mode 100644 nixos/modules/virtualisation/tests/docker.nix
 delete mode 100644 nixos/tests/docker.nix

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 92fe98f3f9c2..a54d493b8e96 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -134,4 +134,8 @@ in
     })
   ]);
 
+  meta.tests = {
+    docker = ./tests/docker.nix;
+  };
+
 }
diff --git a/nixos/modules/virtualisation/tests/docker.nix b/nixos/modules/virtualisation/tests/docker.nix
new file mode 100644
index 000000000000..8d82ced548ea
--- /dev/null
+++ b/nixos/modules/virtualisation/tests/docker.nix
@@ -0,0 +1,26 @@
+# This test runs docker and checks if simple container starts
+
+{ pkgs, ...} : {
+  name = "docker";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  nodes = {
+    docker =
+      { config, pkgs, ... }:
+        {
+          virtualisation.docker.enable = true;
+        };
+    };
+
+  testScript = ''
+    startAll;
+
+    $docker->waitForUnit("sockets.target");
+    $docker->succeed("tar cv --files-from /dev/null | docker import - scratchimg");
+    $docker->succeed("docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10");
+    $docker->succeed("docker ps | grep sleeping");
+    $docker->succeed("docker stop sleeping");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index d315a66e5eff..ddeaa5431c3e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -258,7 +258,6 @@ in rec {
   tests.boot = callSubTests tests/boot.nix {};
   tests.boot-stage1 = callTest tests/boot-stage1.nix {};
   tests.chromium = (callSubTests tests/chromium.nix { system = "x86_64-linux"; }).stable;
-  tests.docker = hydraJob (import tests/docker.nix { system = "x86_64-linux"; });
   tests.dnscrypt-proxy = callTest tests/dnscrypt-proxy.nix { system = "x86_64-linux"; };
   tests.ecryptfs = callTest tests/ecryptfs.nix {};
   tests.etcd = hydraJob (import tests/etcd.nix { system = "x86_64-linux"; });
@@ -302,9 +301,9 @@ in rec {
   tests.module = moduleTests {
     cadvisor = { systems = [ "x86_64-linux" ]; };
     kubernetes = { systems = [ "x86_64-linux" ]; };
+    docker = { systems = [ "x86_64-linux" ]; };
   };
 
-
   /* Build a bunch of typical closures so that Hydra can keep track of
      the evolution of closure sizes. */
 
diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
deleted file mode 100644
index 1b57a94a05d4..000000000000
--- a/nixos/tests/docker.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# This test runs docker and checks if simple container starts
-
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "docker";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  nodes = {
-    docker =
-      { config, pkgs, ... }:
-        {
-          virtualisation.docker.enable = true;
-        };
-    };
-
-  testScript = ''
-    startAll;
-
-    $docker->waitForUnit("sockets.target");
-    $docker->succeed("tar cv --files-from /dev/null | docker import - scratchimg");
-    $docker->succeed("docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10");
-    $docker->succeed("docker ps | grep sleeping");
-    $docker->succeed("docker stop sleeping");
-  '';
-})
