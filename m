From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] neutron: enable snabb
Date: Thu, 13 Oct 2016 20:29:33 +0000
Message-ID: <19529.patch.5b017f15392e@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/5b017f15392ee5615c9988b6dace151123ccf9fb
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/neutron.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index ad94931d808b..a5d98732a7d1 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -32,9 +32,9 @@ let
   '';
   ml2PluginConf = pkgs.writeText "ml2.conf" ''
     [ml2]
-    type_drivers = flat,vlan
+    type_drivers = flat,vlan,zone
     tenant_network_types =
-    mechanism_drivers = linuxbridge
+    mechanism_drivers = linuxbridge,snabb
     extension_drivers = port_security
 
     [ml2_type_flat]
