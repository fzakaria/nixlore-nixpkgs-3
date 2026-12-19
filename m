From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvswitch-dpdk: add system test suite to passthru.tests
Date: Sat, 19 Dec 2026 23:54:32 +0000
Message-ID: <604857.patch.6af00340eba6@nixpkgs.nixlore.dev>
In-Reply-To: <604857@nixpkgs.nixlore.dev>
References: <604857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604857/commits/6af00340eba6236b35f9b4b8a256dfbee311c0ae
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/package.nix |  6 ++
 pkgs/by-name/op/openvswitch/tests.nix   | 96 +++++++++++++++++--------
 2 files changed, 74 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index c6fb712f81eb..390722bfaeba 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -170,6 +170,12 @@ stdenv.mkDerivation (finalAttrs: {
     }
     // lib.optionalAttrs (!withDPDK) {
       system-kernel = callPackage ./tests.nix { openvswitch = finalAttrs.finalPackage; };
+    }
+    // lib.optionalAttrs withDPDK {
+      system-dpdk = callPackage ./tests.nix {
+        openvswitch = finalAttrs.finalPackage;
+        inherit dpdk withDPDK;
+      };
     };
 
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/op/openvswitch/tests.nix b/pkgs/by-name/op/openvswitch/tests.nix
index 5988d115a367..e3cbecce0286 100644
--- a/pkgs/by-name/op/openvswitch/tests.nix
+++ b/pkgs/by-name/op/openvswitch/tests.nix
@@ -1,6 +1,28 @@
-{ openvswitch, testers }:
+{
+  lib,
+  openvswitch,
+  dpdk,
+  testers,
+  withDPDK ? false,
+}:
 
 let
+  hugepageCount = 1024;
+  hugepageSizeMiB = 2;
+
+  mode = if withDPDK then "dpdk" else "kernel";
+  suites = {
+    kernel = {
+      makeTarget = "check-kernel";
+      testSuite = "system-kmod-testsuite";
+    };
+    dpdk = {
+      makeTarget = "check-dpdk";
+      testSuite = "system-dpdk-testsuite";
+    };
+  };
+  suite = suites.${mode};
+
   systemTestData = openvswitch.overrideAttrs {
     doCheck = false;
     outputs = [ "out" ];
@@ -10,10 +32,10 @@ let
   };
 in
 testers.runNixOSTest {
-  name = "openvswitch-system-tests-kernel";
+  name = "openvswitch-system-tests-${mode}";
 
   nodes.machine =
-    { pkgs, ... }:
+    { options, pkgs, ... }:
     let
       python = pkgs.python3.withPackages (
         ps: with ps; [
@@ -24,6 +46,16 @@ testers.runNixOSTest {
       );
     in
     {
+      virtualisation = lib.optionalAttrs withDPDK {
+        cores = 8; # Some tests assume 8+ CPUs.
+        memorySize = options.virtualisation.memorySize.default + hugepageCount * hugepageSizeMiB;
+      };
+
+      # Reserve hugepages for OVS and testpmd.
+      boot.kernelParams = lib.optionals withDPDK [
+        "hugepagesz=${toString hugepageSizeMiB}M"
+        "hugepages=${toString hugepageCount}"
+      ];
       boot.kernelModules = [ "tun" ];
 
       networking = {
@@ -34,41 +66,49 @@ testers.runNixOSTest {
       # Configure records the interpreter's absolute path in the testsuite.
       environment.variables.PYTHONPATH = "${python}/${pkgs.python3.sitePackages}";
 
-      environment.systemPackages = with pkgs; [
-        conntrack-tools
-        curl
-        ethtool
-        gnumake
-        iproute2
-        iptables
-        iputils
-        kmod
-        lftp
-        net-tools
-        netcat-openbsd
-        procps
-        tcpdump
-        util-linux
-        which
-        python
-        # Upstream tests still invoke the ping6 compatibility command.
-        # https://mail.openvswitch.org/pipermail/ovs-dev/2026-December/439449.html
-        (writeShellScriptBin "ping6" ''
-          exec ${iputils}/bin/ping -6 "$@"
-        '')
-      ];
+      environment.systemPackages =
+        with pkgs;
+        [
+          conntrack-tools
+          curl
+          ethtool
+          gnumake
+          iproute2
+          iptables
+          iputils
+          kmod
+          lftp
+          net-tools
+          netcat-openbsd
+          procps
+          tcpdump
+          util-linux
+          which
+          python
+          # Upstream tests still invoke the ping6 compatibility command.
+          # https://mail.openvswitch.org/pipermail/ovs-dev/2026-December/439449.html
+          (writeShellScriptBin "ping6" ''
+            exec ${iputils}/bin/ping -6 "$@"
+          '')
+        ]
+        ++ lib.optional withDPDK dpdk;
     };
 
   testScript = ''
     machine.wait_for_unit("multi-user.target")
+  ''
+  + lib.optionalString withDPDK ''
+    machine.wait_for_unit("dev-hugepages.mount")
+  ''
+  + ''
     machine.succeed(
         "mkdir -p /build",
         # Makefiles contain absolute references to the build directory.
         "cp -a ${systemTestData} /build/source",
         "chmod -R u+w /build/source",
         r"""
-        if ! make -C /build/source check-kernel >&2; then
-          cat /build/source/tests/system-kmod-testsuite.log >&2
+        if ! make -C /build/source ${suite.makeTarget} >&2; then
+          cat /build/source/tests/${suite.testSuite}.log >&2
           exit 1
         fi
         """,
