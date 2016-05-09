From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] fix default route setting: prefer not to use gateways where we don't have an address for.
Date: Mon, 09 May 2016 09:37:09 +0000
Message-ID: <15317.patch.a4e9465ec181@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/a4e9465ec181476e0845d135e69423b1627c2a94
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/network.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/network.nix b/nixos/modules/flyingcircus/platform/network.nix
index e69efb790dfd..9fde6a7732b9 100644
--- a/nixos/modules/flyingcircus/platform/network.nix
+++ b/nixos/modules/flyingcircus/platform/network.nix
@@ -48,12 +48,19 @@ let
   };
 
   get_policy_routing_for_interface = interfaces: interface_name:
-    map (network: {
-       priority = lib.attrByPath [ interface_name ] 100 routing_priorities;
+    map (network:
+    let
+      addresses = getAttr network (getAttr interface_name interfaces).networks;
+    in
+    {
+       priority =
+        if builtins.length addresses == 0
+        then 1000
+        else lib.attrByPath [ interface_name ] 100 routing_priorities;
        network = network;
        interface = interface_name;
        gateway = getAttr network (getAttr interface_name interfaces).gateways;
-       addresses = getAttr network (getAttr interface_name interfaces).networks;
+       addresses = addresses;
        family = if (fclib.isIp4 network) then "4" else "6";
      }) (attrNames interfaces.${interface_name}.gateways);
 
