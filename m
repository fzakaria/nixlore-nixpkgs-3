From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.networking: add nftables support
Date: Sat, 26 Dec 2026 18:57:40 +0000
Message-ID: <607732.patch.66cc2e677ccc@nixpkgs.nixlore.dev>
In-Reply-To: <607732@nixpkgs.nixlore.dev>
References: <607732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607732/commits/66cc2e677ccc69eb97d1c0e733a6167e6541b5cf
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepare for #477049.

iptables/nftables package is already included in systemPackages
from the firewall module.
---
 nixos/tests/networking/networkd-and-scripted.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index ac0970728701..9bd49f13c521 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -447,7 +447,6 @@ let
       nodes.client =
         { pkgs, ... }:
         {
-          environment.systemPackages = [ pkgs.iptables ]; # to debug firewall rules
           virtualisation.interfaces.enp1s0.vlan = 1;
           networking = {
             useNetworkd = networkd;
@@ -476,11 +475,11 @@ let
             router.log("**********************************************")
             router.succeed("ip addr >&2")
             router.succeed("ip route >&2")
-            router.execute("iptables-save >&2")
+            router.execute("nixos-firewall-tool show >&2")
             client.log("==============================================")
             client.succeed("ip addr >&2")
             client.succeed("ip route >&2")
-            client.execute("iptables-save >&2")
+            client.execute("nixos-firewall-tool show >&2")
             client.log("##############################################")
 
         with subtest("Test macvlan creates routable ips"):
@@ -884,12 +883,17 @@ let
     gre =
       let
         node =
-          { ... }:
+          { config, ... }:
           {
             networking = {
               useNetworkd = networkd;
               useDHCP = false;
-              firewall.extraCommands = "ip6tables -A nixos-fw -p gre -j nixos-fw-accept";
+              firewall.extraCommands = lib.optionalString (
+                config.networking.firewall.backend == "iptables"
+              ) "ip6tables -A nixos-fw -p gre -j nixos-fw-accept";
+              firewall.extraInputRules = lib.optionalString (
+                config.networking.firewall.backend == "nftables"
+              ) "meta l4proto gre accept";
             };
           };
       in
