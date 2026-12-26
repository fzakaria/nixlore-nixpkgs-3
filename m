From: "VykosMolt" <270193506+VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] nixosTests.hardinfo2: init
Date: Sat, 26 Dec 2026 20:32:33 +0000
Message-ID: <607759.patch.b5cc49ca55f9@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/b5cc49ca55f902687cf73a3f1309e0f487bce1f9
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starts the root helper service and checks that it finds its tools.

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/hardinfo2.nix             | 24 ++++++++++++++++++++++++
 pkgs/by-name/ha/hardinfo2/package.nix |  8 ++++++--
 3 files changed, 31 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/hardinfo2.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3a85aa344dc..d0c0ba0491d5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -773,6 +773,7 @@ in
     package = pkgs.hadoop_3_3;
   };
   haproxy = runTest ./haproxy.nix;
+  hardinfo2 = runTest ./hardinfo2.nix;
   harmonia = runTest ./harmonia.nix;
   haste-server = runTest ./haste-server.nix;
   hbase2 = runTest {
diff --git a/nixos/tests/hardinfo2.nix b/nixos/tests/hardinfo2.nix
new file mode 100644
index 000000000000..c41ec8721ec0
--- /dev/null
+++ b/nixos/tests/hardinfo2.nix
@@ -0,0 +1,24 @@
+{ lib, ... }:
+{
+  name = "hardinfo2";
+  meta.maintainers = with lib.maintainers; [
+    sigmanificient
+    jk
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      systemd.packages = [ pkgs.hardinfo2 ];
+    };
+
+  testScript = ''
+    machine.succeed("systemctl start hardinfo2.service")
+    machine.wait_until_succeeds("systemctl show -p SubState hardinfo2.service | grep exited")
+
+    machine.succeed("grep System /run/hardinfo2/systype")
+    # QEMU makes up its DIMMs, but it does fill in the DMI table for them.
+    machine.succeed("grep 'Memory Device' /run/hardinfo2/dmi_memory")
+    machine.fail("journalctl -u hardinfo2.service | grep 'not found'")
+  '';
+}
diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index 65b967c23eb0..b6ec47a69743 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -49,6 +49,7 @@
   xrandr,
 
   nix-update-script,
+  nixosTests,
 
   printingSupport ? true,
 }:
@@ -161,8 +162,11 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "ExecStart=/usr/bin/hwinfo2_fetch_sysdata" "ExecStart=$out/bin/hwinfo2_fetch_sysdata"
   '';
 
-  # account for tags having a release- prefix
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+  passthru = {
+    # account for tags having a release- prefix
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+    tests = { inherit (nixosTests) hardinfo2; };
+  };
 
   meta = {
     description = "System information and benchmarks for Linux systems";
