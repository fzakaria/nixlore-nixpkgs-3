From: "z0xca" <185145122+z0xca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rnsd: change port from 27916 to 29716
Date: Sat, 26 Dec 2026 05:49:43 +0000
Message-ID: <607529.patch.cb55c96865c6@nixpkgs.nixlore.dev>
In-Reply-To: <607529@nixpkgs.nixlore.dev>
References: <607529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607529/commits/cb55c96865c6588bde4beb164c6c5b8e408de178
X-GitHub-Login: z0xca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/rnsd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/rnsd.nix b/nixos/modules/services/networking/rnsd.nix
index 113047e79c2e..f19f7d45bd09 100644
--- a/nixos/modules/services/networking/rnsd.nix
+++ b/nixos/modules/services/networking/rnsd.nix
@@ -64,7 +64,7 @@ in
         type = lib.types.bool;
         default = false;
         description = ''
-          Whether to open the UDP ports (27916, 42671) used for multicast peer discovery when the AutoInterface is enabled.
+          Whether to open the UDP ports (29716, 42671) used for multicast peer discovery when the AutoInterface is enabled.
         '';
       };
 
@@ -155,11 +155,11 @@ in
 
     networking.firewall = lib.mkIf cfg.openMulticastPorts {
       extraCommands = lib.optionalString (!config.networking.nftables.enable) ''
-        ip46tables -A nixos-fw -p udp -m pkttype --pkt-type multicast -m multiport --dports 27916,42671 -j nixos-fw-accept
+        ip46tables -A nixos-fw -p udp -m pkttype --pkt-type multicast -m multiport --dports 29716,42671 -j nixos-fw-accept
       '';
 
       extraInputRules = lib.optionalString config.networking.nftables.enable ''
-        meta l4proto udp pkttype multicast udp dport { 27916, 42671 } accept
+        meta l4proto udp pkttype multicast udp dport { 29716, 42671 } accept
       '';
     };
   };
