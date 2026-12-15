From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixosTests.hans: init
Date: Tue, 15 Dec 2026 18:48:31 +0000
Message-ID: <602901.patch.7d68ed3d6f1e@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/7d68ed3d6f1e6c127c9a4f68eb56abe91dc22de0
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/hans.nix             | 51 ++++++++++++++++++++++++++++++++
 pkgs/by-name/ha/hans/package.nix |  8 ++++-
 3 files changed, 59 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/hans.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..2ffa24d312d0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -844,6 +844,7 @@ in
     inherit handleTestOn;
     package = pkgs.hadoop_3_3;
   };
+  hans = runTest ./hans.nix;
   haproxy = runTest ./haproxy.nix;
   harmonia = runTest ./harmonia.nix;
   harmonia-gc = runTest ./harmonia-gc.nix;
diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
new file mode 100644
index 000000000000..f1c0d3ee3797
--- /dev/null
+++ b/nixos/tests/hans.nix
@@ -0,0 +1,51 @@
+{ lib, ... }:
+let
+  passwordFile = builtins.toFile "hans-passphrase" "secret";
+in
+{
+  name = "hans";
+  meta.maintainers = with lib.maintainers; [ friedrich ];
+
+  nodes = {
+    server = {
+      services.hans.server = {
+        enable = true;
+        network = "10.1.2.0";
+        extraArgs = [ "-v" ];
+        respondToPings = true;
+        inherit passwordFile;
+      };
+    };
+
+    client = {
+      services.hans.clients.test = {
+        server = "server";
+        extraArgs = [ "-v" ];
+        inherit passwordFile;
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("hans.service")
+    client.wait_for_unit("hans-test.service")
+
+    with subtest("the client gets an address and is reachable through the tunnel"):
+        client.wait_until_succeeds("ip -4 addr show | grep -q 'inet 10.1.2.100/'", timeout=60)
+        # The server's kernel ignores pings while Hans runs, so the server
+        # pings the client.
+        server.succeed("ping -c 3 -W 2 10.1.2.100")
+
+    with subtest("extraArgs reach the command line"):
+        server.succeed("pgrep -a -x hans | grep -q -- ' -v'")
+        client.succeed("pgrep -a -x hans | grep -q -- ' -v'")
+
+    with subtest("the kernel's echo replies are off only while the server runs"):
+        server.succeed("test $(sysctl -n net.ipv4.icmp_echo_ignore_all) = 1")
+        # Hans answers the ping in place of the kernel.
+        client.succeed("ping -c 3 -W 2 server")
+        server.systemctl("stop hans")
+        server.succeed("test $(sysctl -n net.ipv4.icmp_echo_ignore_all) = 0")
+  '';
+}
diff --git a/pkgs/by-name/ha/hans/package.nix b/pkgs/by-name/ha/hans/package.nix
index fb5c84ad4897..1403ad7d184b 100644
--- a/pkgs/by-name/ha/hans/package.nix
+++ b/pkgs/by-name/ha/hans/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,7 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) hans;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "IP over ICMP tunnel";
