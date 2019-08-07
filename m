From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wireguard: allow whole-internet VPN configuration
Date: Wed, 07 Aug 2019 22:21:03 +0000
Message-ID: <66300.patch.739af5d260a4@nixpkgs.nixlore.dev>
In-Reply-To: <66300@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300/commits/739af5d260a425960a9caf7303017a45a22043e6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mimick wg-quick's fwmark business.

wg-quick enables loose reverse path checking, so we do the same here.

To setup a whole-internet VPN with Wireguard after this commit, on
your "client" peer, add these settings:

    networking.nameservers = [ "4.2.2.2" "4.2.2.3" ];
    networking.wireguard.interfaces.wg0.fwmark = 51820;
    networking.wireguard.interfaces.wg0.table = "51820";

and still on your client's configuration, set your "server" peer's
entry to:

    networking.wireguard.interfaces.wg0.peers = [
      ...
      {
        ...
        allowedIPs = [ "0.0.0.0/0" ];
      }
    ];

On your server, you need:

    boot.kernel.sysctl."net.ipv4.ip_forward" = "1";

and to run (not sure how to best represent it in NixOS config):

    sudo iptables -t nat -A POSTROUTING -j MASQUERADE
---
 .../modules/services/networking/wireguard.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 4176da2c8cb8..2a1f9d986030 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -98,6 +98,19 @@ let
         "main".'';
       };
 
+      fwmark = mkOption {
+        default = null;
+        example = 51820;
+        type = types.nullOr types.int;
+        description = ''
+          Mark packets with this value in fwmark.
+
+          Useful for whole-internet VPNs to allow all traffic to go
+          through wireguard, except for packets destined to the
+          wireguard endpoint.
+        '';
+      };
+
       peers = mkOption {
         default = [];
         description = "Peers linked to the interface.";
@@ -316,12 +329,22 @@ let
           wg set ${name} private-key ${privKey} ${
             optionalString (values.listenPort != null) " listen-port ${toString values.listenPort}"}
 
+          ${optionalString (values.fwmark != null) ''
+            wg set ${name} fwmark "${toString values.fwmark}"
+            ip rule add not fwmark "${toString values.fwmark}" table "${toString values.table}"
+            ip rule add table "${values.table}" suppress_prefixlength 0
+          ''}
+
           ip link set up dev ${name}
 
           ${values.postSetup}
         '';
 
         postStop = ''
+          ${optionalString (values.fwmark != null) ''
+            ip rule delete not fwmark "${toString values.fwmark}" table "${toString values.table}"
+            ip rule delete table "${values.table}" suppress_prefixlength 0
+          ''}
           ip link del dev ${name}
           ${values.postShutdown}
         '';
@@ -391,6 +414,7 @@ in
           message = "networking.wireguard.interfaces.${interfaceName} peer «${peer.publicKey}» has both presharedKey and presharedKeyFile set, but only one can be used.";
         }) all_peers;
 
+    networking.firewall.checkReversePath = "loose";
     boot.extraModulePackages = [ kernel.wireguard ];
     environment.systemPackages = [ pkgs.wireguard-tools ];
 
