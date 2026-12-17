From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: add upstream kernel system test suite
Date: Thu, 17 Dec 2026 02:14:30 +0000
Message-ID: <603483.patch.ca4025fdaca4@nixpkgs.nixlore.dev>
In-Reply-To: <603483@nixpkgs.nixlore.dev>
References: <603483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603483/commits/ca4025fdaca4eb21935139f87b4796b62843a18b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the suite in a NixOS VM, like in `ovn`.

Assisted-by:Codex, GPT-6.1-Sol high
---
 pkgs/by-name/op/openvswitch/package.nix |  4 ++
 pkgs/by-name/op/openvswitch/tests.nix   | 77 +++++++++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/op/openvswitch/tests.nix

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index ede7b243e21e..f2c2f1d39dfd 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -7,6 +7,7 @@
   autoconf,
   automake,
   bashInteractive,
+  callPackage,
   dpdk,
   fetchFromGitHub,
   installShellFiles,
@@ -164,6 +165,9 @@ stdenv.mkDerivation (finalAttrs: {
       default = nixosTests.openvswitch;
       incus = nixosTests.incus-lts.openvswitch;
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    }
+    // lib.optionalAttrs (!withDPDK) {
+      system-kernel = callPackage ./tests.nix { openvswitch = finalAttrs.finalPackage; };
     };
 
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/op/openvswitch/tests.nix b/pkgs/by-name/op/openvswitch/tests.nix
new file mode 100644
index 000000000000..5988d115a367
--- /dev/null
+++ b/pkgs/by-name/op/openvswitch/tests.nix
@@ -0,0 +1,77 @@
+{ openvswitch, testers }:
+
+let
+  systemTestData = openvswitch.overrideAttrs {
+    doCheck = false;
+    outputs = [ "out" ];
+    installPhase = "cp -a . $out";
+    postInstall = "";
+    dontFixup = true;
+  };
+in
+testers.runNixOSTest {
+  name = "openvswitch-system-tests-kernel";
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      python = pkgs.python3.withPackages (
+        ps: with ps; [
+          packaging
+          pyftpdlib
+          tftpy
+        ]
+      );
+    in
+    {
+      boot.kernelModules = [ "tun" ];
+
+      networking = {
+        firewall.enable = false;
+        useDHCP = false;
+      };
+
+      # Configure records the interpreter's absolute path in the testsuite.
+      environment.variables.PYTHONPATH = "${python}/${pkgs.python3.sitePackages}";
+
+      environment.systemPackages = with pkgs; [
+        conntrack-tools
+        curl
+        ethtool
+        gnumake
+        iproute2
+        iptables
+        iputils
+        kmod
+        lftp
+        net-tools
+        netcat-openbsd
+        procps
+        tcpdump
+        util-linux
+        which
+        python
+        # Upstream tests still invoke the ping6 compatibility command.
+        # https://mail.openvswitch.org/pipermail/ovs-dev/2026-December/439449.html
+        (writeShellScriptBin "ping6" ''
+          exec ${iputils}/bin/ping -6 "$@"
+        '')
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed(
+        "mkdir -p /build",
+        # Makefiles contain absolute references to the build directory.
+        "cp -a ${systemTestData} /build/source",
+        "chmod -R u+w /build/source",
+        r"""
+        if ! make -C /build/source check-kernel >&2; then
+          cat /build/source/tests/system-kmod-testsuite.log >&2
+          exit 1
+        fi
+        """,
+    )
+  '';
+}
