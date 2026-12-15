From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: add support for ProxyNeighbor
Date: Tue, 15 Dec 2026 17:43:15 +0000
Message-ID: <602876.patch.4a545b8971ed@nixpkgs.nixlore.dev>
In-Reply-To: <602876@nixpkgs.nixlore.dev>
References: <602876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602876/commits/4a545b8971ed451fc39d741aaf4a9c6e8ef06eea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 605a4350f1ef7a1c0deea842c614c0dfc4ab48d4)
---
 nixos/modules/system/boot/networkd.nix |  1 +
 nixos/tests/systemd-networkd.nix       | 15 +++++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 4db3f73133a5..00fcdb54393a 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1171,6 +1171,7 @@ let
           "IPv4ProxyARP"
           "IPv4ProxyARPPrivateVLAN"
           "IPv6ProxyNDP"
+          "ProxyNeighbor"
           "IPv6ProxyNDPAddress"
           "IPv6SendRA"
           "DHCPPrefixDelegation"
diff --git a/nixos/tests/systemd-networkd.nix b/nixos/tests/systemd-networkd.nix
index 940192b1ad7f..ae16fbc9fadc 100644
--- a/nixos/tests/systemd-networkd.nix
+++ b/nixos/tests/systemd-networkd.nix
@@ -84,6 +84,13 @@ let
               "192.168.1.${nodeId}/24"
               "fe80::${nodeId}/64"
             ];
+            networkConfig = {
+              ProxyNeighbor = [
+                "192.168.1.100"
+                "2001:db8::100"
+              ];
+              IPv6ProxyNDPAddress = "2001:db8::200"; # should still work
+            };
             routingPolicyRules = [
               {
                 Table = 10;
@@ -175,6 +182,14 @@ in
     node1.succeed("grep RouteTable=custom:23 /etc/systemd/networkd.conf")
     node1.succeed("sudo ip route show table custom | grep '10.0.0.0/24 via 10.0.0.1 dev wg0 proto static'")
 
+    with subtest("Neighbor proxies"):
+        for node in (node1, node2):
+            node.succeed(
+                "ip -4 neighbour show proxy dev eth1 | grep -Fw 192.168.1.100",
+                "ip -6 neighbour show proxy dev eth1 | grep -Fw 2001:db8::100",
+                "ip -6 neighbour show proxy dev eth1 | grep -Fw 2001:db8::200",
+            )
+
     # ================================
     # Wireguard
     # ================================
