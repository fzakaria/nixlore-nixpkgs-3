From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.sub-store: init
Date: Fri, 02 Jan 2026 16:22:38 +0000
Message-ID: <476275.patch.c272e1b0ca7d@nixpkgs.nixlore.dev>
In-Reply-To: <476275@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275/commits/c272e1b0ca7d07e92052e6adc507ff4d77d5edae
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/sub-store.nix                     | 76 +++++++++++++++++++
 .../by-name/su/sub-store-frontend/package.nix |  8 +-
 pkgs/by-name/su/sub-store/package.nix         |  8 +-
 4 files changed, 91 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/sub-store.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..689dd4c9b1a9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1784,6 +1784,7 @@ in
   stub-ld = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stub-ld.nix { };
   stump = runTest ./web-apps/stump.nix;
   stunnel = import ./stunnel.nix { inherit runTest; };
+  sub-store = runTest ./sub-store.nix;
   sudo = runTest ./sudo.nix;
   sudo-rs = runTest ./sudo-rs.nix;
   sunshine = runTest ./sunshine.nix;
diff --git a/nixos/tests/sub-store.nix b/nixos/tests/sub-store.nix
new file mode 100644
index 000000000000..356d18e96a06
--- /dev/null
+++ b/nixos/tests/sub-store.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  testPort = 54321;
+  secretPath = "/random-path";
+
+  proxyData = {
+    type = "socks5";
+    host = "127.0.0.1";
+    port = "7890";
+  };
+  dataFile = pkgs.writers.writeJSON "sub-store.json" {
+    schemaVersion = "2.0";
+    subs = [
+      {
+        content = "${proxyData.type}://${proxyData.host}:${proxyData.port}";
+        name = "test";
+        source = "local";
+      }
+    ];
+  };
+in
+{
+  name = "sub-store";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      systemd.tmpfiles.rules = [
+        "C /var/lib/sub-store/sub-store.json 0666 root root - ${dataFile}"
+      ];
+
+      services.sub-store = {
+        enable = true;
+        openFirewall = true;
+        port = testPort;
+        mergeMode = true;
+        environmentFile = pkgs.writeText "sub-store-env" (
+          lib.generators.toKeyValue { } {
+            SUB_STORE_FRONTEND_BACKEND_PATH = secretPath;
+          }
+        );
+      };
+    };
+
+  extraPythonPackages =
+    p: with p; [
+      pyyaml
+      types-pyyaml
+    ];
+
+  testScript = # py
+    ''
+      import yaml
+
+      start_all()
+
+      machine.wait_for_file("/var/lib/sub-store/sub-store.json")
+      machine.wait_for_unit("sub-store.service")
+      machine.wait_for_open_port(${toString testPort})
+
+      with subtest("Verify API response"):
+          response = machine.succeed("curl -sSf 'http://127.0.0.1:${toString testPort}${secretPath}/download/test?target=ShadowRocket'")
+
+          data = yaml.safe_load(response)
+
+          assert data["proxies"][0]["type"] == "${proxyData.type}"
+          assert data["proxies"][0]["server"] == "${proxyData.host}"
+          assert data["proxies"][0]["port"] == ${proxyData.port}
+    '';
+
+  meta.maintainers = with lib.maintainers; [ moraxyc ];
+}
diff --git a/pkgs/by-name/su/sub-store-frontend/package.nix b/pkgs/by-name/su/sub-store-frontend/package.nix
index 2f0bb010550c..6cc502164ae4 100644
--- a/pkgs/by-name/su/sub-store-frontend/package.nix
+++ b/pkgs/by-name/su/sub-store-frontend/package.nix
@@ -8,6 +8,7 @@
   pnpmConfigHook,
   nix-update-script,
   nodejs,
+  nixosTests,
 }:
 let
   pnpm = pnpm_11;
@@ -46,7 +47,12 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) sub-store;
+    };
+  };
 
   meta = {
     description = "Sub-Store Progressive Web App";
diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index 9668fe58f185..61a0e2e79cac 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -8,6 +8,7 @@
   pnpmConfigHook,
   makeBinaryWrapper,
   nix-update-script,
+  nixosTests,
 
   nodejs,
 }:
@@ -66,7 +67,12 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) sub-store;
+    };
+  };
 
   meta = {
     description = "Advanced Subscription Manager for QX, Loon, Surge, Stash, Egern and Shadowrocket";
