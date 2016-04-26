From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] Clean up policy routing code
Date: Tue, 26 Apr 2016 09:01:11 +0000
Message-ID: <14995.patch.4302605f64ac@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/4302605f64aca2c7bb2d75ad4b9784088f1642ec
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #19852
---
 .../modules/flyingcircus/platform/network.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/network.nix b/nixos/modules/flyingcircus/platform/network.nix
index 8a03b274c8dd..a442798e6928 100644
--- a/nixos/modules/flyingcircus/platform/network.nix
+++ b/nixos/modules/flyingcircus/platform/network.nix
@@ -54,18 +54,13 @@ let
 
   get_policy_routing_for_interface = interfaces: interface_name:
     map (network: {
-           priority =
-            if hasAttr interface_name routing_priorities
-            then getAttr interface_name routing_priorities
-            else 100;
-           network = network;
-           interface = interface_name;
-           gateway = getAttr network (getAttr interface_name interfaces).gateways;
-           addresses = getAttr network (getAttr interface_name interfaces).networks;
-           family = if (is_ip4 network) then "4" else "6";
-         })
-        (attrNames
-          (getAttr interface_name interfaces).gateways);
+       priority = lib.attrByPath [ interface_name ] 100 routing_priorities;
+       network = network;
+       interface = interface_name;
+       gateway = getAttr network (getAttr interface_name interfaces).gateways;
+       addresses = getAttr network (getAttr interface_name interfaces).networks;
+       family = if (is_ip4 network) then "4" else "6";
+     }) (attrNames interfaces.${interface_name}.gateways);
 
 
   # Those policy routing rules ensure that we can run multiple IP networks
