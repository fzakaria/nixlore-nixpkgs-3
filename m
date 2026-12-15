From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/networkd: add test for netdev reloads
Date: Tue, 15 Dec 2026 18:15:30 +0000
Message-ID: <602892.patch.79494d4e9020@nixpkgs.nixlore.dev>
In-Reply-To: <602892@nixpkgs.nixlore.dev>
References: <602892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602892/commits/79494d4e902076e2baf8a4f7f6d79be674c3caf1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checks the invocation id of the networkd unit before
and after a change to a networkd bridge device.

also add xqtc161 as a maintainer for this test.

(cherry picked from commit 7df402e485bbeea574a87d41d2ae66181730b5c5)
---
 nixos/tests/all-tests.nix                     |  1 +
 .../tests/systemd-networkd-netdev-reload.nix  | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 nixos/tests/systemd-networkd-netdev-reload.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3811aa921a09..94a48ac69ebb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1664,6 +1664,7 @@ in
   systemd-networkd-ipv6-prefix-delegation =
     handleTest ./systemd-networkd-ipv6-prefix-delegation.nix
       { };
+  systemd-networkd-netdev-reload = runTest ./systemd-networkd-netdev-reload.nix;
   systemd-networkd-vrf = runTest ./systemd-networkd-vrf.nix;
   systemd-no-tainted = runTest ./systemd-no-tainted.nix;
   systemd-nspawn = runTest ./systemd-nspawn.nix;
diff --git a/nixos/tests/systemd-networkd-netdev-reload.nix b/nixos/tests/systemd-networkd-netdev-reload.nix
new file mode 100644
index 000000000000..fa5db9a6a94e
--- /dev/null
+++ b/nixos/tests/systemd-networkd-netdev-reload.nix
@@ -0,0 +1,39 @@
+{ lib, ... }:
+{
+  name = "systemd-networkd-netdev-reload";
+  # changes the bridge priority from 1024 to 2048 and checks whether the networkd service invocation id changed after the
+  # reload. if it is the same as it was before the reload we know no service restart happened.
+
+  meta.maintainers = [ lib.maintainers.xqtc161 ];
+
+  nodes.machine =
+    { lib, ... }:
+    {
+      networking.useNetworkd = true;
+      networking.useDHCP = false;
+
+      systemd.network.netdevs."10-br0" = {
+        netdevConfig = {
+          Name = "br0";
+          Kind = "bridge";
+        };
+        bridgeConfig.Priority = 1024;
+      };
+
+      specialisation.netdev-reload.configuration = {
+        systemd.network.netdevs."10-br0".bridgeConfig.Priority = lib.mkForce 2048;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("systemd-networkd.service")
+    machine.wait_until_succeeds("test $(cat /sys/class/net/br0/bridge/priority) = 1024")
+    invocation_id = machine.succeed("systemctl show --value -p InvocationID systemd-networkd.service").strip()
+    assert invocation_id
+
+    machine.succeed("/run/current-system/specialisation/netdev-reload/bin/switch-to-configuration test")
+
+    machine.wait_until_succeeds("test $(cat /sys/class/net/br0/bridge/priority) = 2048")
+    assert machine.succeed("systemctl show --value -p InvocationID systemd-networkd.service").strip() == invocation_id
+  '';
+}
