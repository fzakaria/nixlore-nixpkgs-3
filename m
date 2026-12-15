From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixosTests.hans: init
Date: Tue, 15 Dec 2026 18:48:31 +0000
Message-ID: <602901.patch.235a1b42ceec@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/235a1b42ceec25b4d492df4be3828ab8c60416af
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/hans.nix             | 70 ++++++++++++++++++++++++++++++++
 pkgs/by-name/ha/hans/package.nix |  8 +++-
 3 files changed, 78 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/hans.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 116a2a863933..2f787094173b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -845,6 +845,7 @@ in
     inherit handleTestOn;
     package = pkgs.hadoop_3_3;
   };
+  hans = runTest ./hans.nix;
   haproxy = runTest ./haproxy.nix;
   harmonia = runTest ./harmonia.nix;
   harmonia-gc = runTest ./harmonia-gc.nix;
diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
new file mode 100644
index 000000000000..dafb529fd1cb
--- /dev/null
+++ b/nixos/tests/hans.nix
@@ -0,0 +1,70 @@
+{ lib, ... }:
+let
+  passwordFile = builtins.toFile "hans-passphrase" "secret";
+in
+{
+  name = "hans";
+  meta.maintainers = with lib.maintainers; [
+    friedrich
+    paumr
+  ];
+
+  nodes = {
+    server = {
+      services.hans.server = {
+        enable = true;
+        network = "10.1.2.0";
+        respondToPings = true;
+        inherit passwordFile;
+      };
+      services.nginx = {
+        enable = true;
+        virtualHosts.default = {
+          default = true;
+          locations."/".return = "200";
+        };
+      };
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+
+    client = {
+      services.hans.clients.test = {
+        server = "server";
+        inherit passwordFile;
+      };
+    };
+
+    client2 = {
+      services.hans.clients.test = {
+        server = "server";
+        inherit passwordFile;
+      };
+    };
+  };
+
+  testScript = ''
+    server.start()
+    client.start()
+    server.wait_for_unit("hans.service")
+    client.wait_for_unit("hans-test.service")
+
+    with subtest("the client gets an address and is reachable through the tunnel"):
+        client.wait_until_succeeds("ip -4 addr show | grep -q 'inet 10.1.2.100/'", timeout=60)
+        # The server's kernel ignores pings, so the server pings the client.
+        server.succeed("ping -c 3 -W 2 10.1.2.100")
+
+    with subtest("the client reaches a web server through the tunnel"):
+        server.wait_for_open_port(80)
+        client.succeed("curl -sf --max-time 10 http://10.1.2.1/")
+
+    with subtest("Hans answers pings in place of the kernel"):
+        server.succeed("test $(sysctl -n net.ipv4.icmp_echo_ignore_all) = 1")
+        client.succeed("ping -c 3 -W 2 server")
+
+    with subtest("a second client gets the next address"):
+        client2.start()
+        client2.wait_until_succeeds("ip -4 addr show | grep -q 'inet 10.1.2.101/'", timeout=60)
+        server.succeed("ping -c 3 -W 2 10.1.2.101")
+        server.succeed("ping -c 3 -W 2 10.1.2.100")
+  '';
+}
diff --git a/pkgs/by-name/ha/hans/package.nix b/pkgs/by-name/ha/hans/package.nix
index 60377ff53a48..681cf0468962 100644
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
