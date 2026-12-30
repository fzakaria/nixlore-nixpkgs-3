From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.systemd-networkd-wait-online: init
Date: Wed, 30 Dec 2026 16:54:20 +0000
Message-ID: <609499.patch.b9c6734d3291@nixpkgs.nixlore.dev>
In-Reply-To: <609499@nixpkgs.nixlore.dev>
References: <609499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609499/commits/b9c6734d329199d501a0f83be26f52ee1a402497
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/systemd-networkd-wait-online.nix | 74 ++++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 nixos/tests/systemd-networkd-wait-online.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e2249d8211a6..1919fd5de103 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1885,6 +1885,7 @@ in
       { };
   systemd-networkd-netdev-reload = runTest ./systemd-networkd-netdev-reload.nix;
   systemd-networkd-vrf = runTest ./systemd-networkd-vrf.nix;
+  systemd-networkd-wait-online = runTest ./systemd-networkd-wait-online.nix;
   systemd-no-tainted = runTest ./systemd-no-tainted.nix;
   systemd-nspawn = runTest ./systemd-nspawn.nix;
   systemd-nsresourced-mountfsd = runTest ./systemd-nsresourced-mountfsd.nix;
diff --git a/nixos/tests/systemd-networkd-wait-online.nix b/nixos/tests/systemd-networkd-wait-online.nix
new file mode 100644
index 000000000000..7877c0709f74
--- /dev/null
+++ b/nixos/tests/systemd-networkd-wait-online.nix
@@ -0,0 +1,74 @@
+{ lib, ... }:
+{
+  name = "systemd-networkd-wait-online";
+
+  defaults.systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
+
+  nodes = {
+    internal = {
+      systemd.network = {
+        enable = true;
+        wait-online.timeout = 30;
+        netdevs."10-internal".netdevConfig = {
+          Name = "internal0";
+          Kind = "dummy";
+        };
+        networks."10-internal" = {
+          matchConfig.Name = "internal0";
+          address = [ "10.10.0.1/24" ];
+          linkConfig.RequiredForOnline = "no";
+        };
+      };
+    };
+
+    uplink = {
+      networking.useNetworkd = true;
+      systemd.network.wait-online.timeout = 30;
+    };
+
+    runtime = {
+      networking.interfaces = lib.mkForce { };
+      systemd.network = {
+        enable = true;
+        wait-online = {
+          enable = true;
+          timeout = 30;
+        };
+      };
+      systemd.services.write-network = {
+        wantedBy = [ "systemd-networkd.service" ];
+        before = [ "systemd-networkd.service" ];
+        unitConfig.DefaultDependencies = false;
+        serviceConfig.Type = "oneshot";
+        script = ''
+          mkdir -p /run/systemd/network
+          cat > /run/systemd/network/10-eth1.network <<EOT
+          [Match]
+          Name=eth1
+          [Network]
+          Address=192.168.1.100/24
+          EOT
+        '';
+      };
+    };
+  };
+
+  testScript = ''
+    WAIT_ONLINE = "systemd-networkd-wait-online.service"
+
+    start_all()
+
+    with subtest("wait-online is disabled when networkd has no uplink"):
+        internal.wait_for_unit("network-online.target")
+        internal.fail(f"systemctl is-active {WAIT_ONLINE}")
+        internal.fail(f"systemctl is-failed {WAIT_ONLINE}")
+
+    with subtest("wait-online runs when an uplink is configured"):
+        uplink.wait_for_unit("network-online.target")
+        uplink.succeed(f"systemctl is-active {WAIT_ONLINE}")
+
+    with subtest("wait-online runs when a network file is written at runtime"):
+        runtime.wait_for_unit("network-online.target")
+        runtime.succeed(f"systemctl is-active {WAIT_ONLINE}")
+  '';
+}
