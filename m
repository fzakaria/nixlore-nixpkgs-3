From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] neutron: enable snabb
Date: Thu, 05 Nov 2015 18:46:53 +0000
Message-ID: <10839.patch.477ec6a31a21@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/477ec6a31a213aee2d95353228ce96c81c177b3c
X-GitHub-Login: domenkozar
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
