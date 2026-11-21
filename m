From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nixos/coolercontrol: add test
Date: Sat, 21 Nov 2026 12:32:41 +0000
Message-ID: <591265.patch.4c129b0e2638@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/4c129b0e2638610e038bce23c7d770a5b81c978a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123241.03n67LY2d4k8cuen8Udu0RTe2X6-clmDxf97X_YEWYE@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/coolercontrol.nix                 | 64 +++++++++++++++++++
 pkgs/by-name/co/coolercontrol-gui/package.nix |  3 +
 pkgs/by-name/co/coolercontrold/package.nix    |  2 +
 4 files changed, 70 insertions(+)
 create mode 100644 nixos/tests/coolercontrol.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 181691fd8101..37dca8dd9867 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -494,6 +494,7 @@ in
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
   convos = runTest ./convos.nix;
+  coolercontrol = runTest ./coolercontrol.nix;
   coredns = runTest ./coredns.nix;
   corerad = runTest ./corerad.nix;
   corteza = runTest ./corteza.nix;
diff --git a/nixos/tests/coolercontrol.nix b/nixos/tests/coolercontrol.nix
new file mode 100644
index 000000000000..80b7332e95f6
--- /dev/null
+++ b/nixos/tests/coolercontrol.nix
@@ -0,0 +1,64 @@
+{ lib, pkgs, ... }:
+let
+  pluginManifest = pkgs.writers.writeTOML "manifest.toml" {
+    args = [ "infinity" ];
+    executable = lib.getExe' pkgs.coreutils "sleep";
+    id = "test";
+    type = "integration";
+  };
+in
+{
+  name = "coolercontrol";
+
+  nodes = {
+    machine = {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+
+      environment.variables.XAUTHORITY = "/home/alice/.Xauthority";
+      programs.coolercontrol.enable = true;
+      test-support.displayManager.auto.user = "alice";
+    };
+
+    plugins = {
+      programs.coolercontrol = {
+        enable = true;
+        plugins.enable = true;
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("Daemon serves the API and the embedded UI"):
+        for node in [machine, plugins]:
+            node.wait_for_unit("coolercontrold.service")
+            node.wait_for_open_port(11987)
+            node.succeed("curl --fail http://localhost:11987/handshake")
+            node.succeed("curl --fail --compressed http://localhost:11987/ | grep -i '<html'")
+
+    with subtest("Daemon finds its runtime programs"):
+        machine.succeed("journalctl -u coolercontrold.service | grep 'stress-ng found at'")
+
+    with subtest("Desktop app connects to the daemon"):
+        machine.wait_for_x()
+        machine.execute("su - alice -c 'DISPLAY=:0 systemd-cat coolercontrol' >&2 &")
+        machine.wait_for_window("CoolerControl")
+        machine.wait_until_succeeds("journalctl | grep 'Successfully connected to the Daemon'", timeout=60)
+
+    with subtest("Plugins run as the unprivileged user"):
+        plugins.succeed(
+            "install -Dm644 ${pluginManifest} /var/lib/coolercontrol/plugins/test/manifest.toml",
+            "systemctl restart coolercontrold.service",
+        )
+        plugins.wait_until_succeeds("systemctl is-active cc-plugin-test.service", timeout=60)
+        plugins.succeed("pgrep --uid cc-plugin-user --full 'sleep infinity'")
+
+    machine.log(machine.execute("systemd-analyze security coolercontrold.service --no-pager")[1])
+  '';
+
+  meta.maintainers = with lib.maintainers; [ codifryed ];
+}
diff --git a/pkgs/by-name/co/coolercontrol-gui/package.nix b/pkgs/by-name/co/coolercontrol-gui/package.nix
index a23a2bad6f96..1da9154716ae 100644
--- a/pkgs/by-name/co/coolercontrol-gui/package.nix
+++ b/pkgs/by-name/co/coolercontrol-gui/package.nix
@@ -4,6 +4,7 @@
   cmake,
   coolercontrold,
   installShellFiles,
+  nixosTests,
   qt6,
   versionCheckHook,
 }:
@@ -45,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   versionCheckKeepEnvironment = [ "QT_QPA_PLATFORM" ];
 
+  passthru.tests = { inherit (nixosTests) coolercontrol; };
+
   meta = {
     inherit (coolercontrold.meta)
       homepage
diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
index 88ea970a66ca..f327ed5df6b7 100644
--- a/pkgs/by-name/co/coolercontrold/package.nix
+++ b/pkgs/by-name/co/coolercontrold/package.nix
@@ -10,6 +10,7 @@
   libglvnd,
   liquidctl,
   nix-update-script,
+  nixosTests,
   pkg-config,
   python3Packages,
   rustPlatform,
@@ -85,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/coolercontrold";
 
   passthru = {
+    tests = { inherit (nixosTests) coolercontrol; };
     ui = callPackage ./ui.nix { coolercontrold = finalAttrs.finalPackage; };
     updateScript = nix-update-script {
       extraArgs = [
