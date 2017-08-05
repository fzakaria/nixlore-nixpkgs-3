From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] strongswan-swanctl: fix test
Date: Sat, 05 Aug 2017 13:07:22 +0000
Message-ID: <27958.patch.ee95cb8169a5@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958/commits/ee95cb8169a5435b860301ecd02510be4b20a525
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/strongswan-swanctl.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/strongswan-swanctl.nix b/nixos/tests/strongswan-swanctl.nix
index 14be2b9f2206..021743021b40 100644
--- a/nixos/tests/strongswan-swanctl.nix
+++ b/nixos/tests/strongswan-swanctl.nix
@@ -19,12 +19,12 @@
 import ./make-test.nix ({ pkgs, ...} :
 
 let
-  ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ip4).address;
-
   allowESP = "iptables --insert INPUT --protocol ESP --jump ACCEPT";
 
   # Shared VPN settings:
   vlan0         = "192.168.0.0/24";
+  carolIp       = "192.168.1.2";
+  moonIp        = "192.168.1.3";
   version       = 2;
   secret        = "0sFpZAZqEN6Ti9sqt4ZP5EWcqx";
   esp_proposals = [ "aes128gcm128-x25519" ];
@@ -38,15 +38,12 @@ in {
       virtualisation.vlans = [ 0 ];
       networking = {
         dhcpcd.enable = false;
-        defaultGateway = ifAddr nodes.moon "eth1";
+        defaultGateway = "192.168.0.3";
       };
     };
 
     moon = {pkgs, config, nodes, ...} :
-      let
-        carolIp = ifAddr nodes.carol "eth1";
-        moonIp  = ifAddr nodes.moon  "eth2";
-        strongswan = config.services.strongswan-swanctl.package;
+      let strongswan = config.services.strongswan-swanctl.package;
       in {
         virtualisation.vlans = [ 0 1 ];
         networking = {
@@ -98,10 +95,7 @@ in {
       };
 
     carol = {pkgs, config, nodes, ...} :
-      let
-        carolIp = ifAddr nodes.carol "eth1";
-        moonIp  = ifAddr nodes.moon  "eth2";
-        strongswan = config.services.strongswan-swanctl.package;
+      let strongswan = config.services.strongswan-swanctl.package;
       in {
         virtualisation.vlans = [ 1 ];
         networking = {
