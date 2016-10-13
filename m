From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] neutron: variabilize metadata secret
Date: Thu, 13 Oct 2016 20:29:55 +0000
Message-ID: <19529.patch.59daf08b6fa3@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/59daf08b6fa388828484e4f01f62c15aa73660a0
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/neutron.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index d0816147bff3..197bb1809bf3 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -43,7 +43,6 @@ let
     enable_ipset = True
 
     [linux_bridge]
-    # TODO: changeme
     physical_interface_mappings = public:${cfg.publicInterface}
 
     [vxlan]
@@ -72,8 +71,7 @@ let
     enable_isolated_metadata = True
     external_network_bridge =
 
-    # TODO: changeme
-    metadata_proxy_shared_secret = METADATA_SECRET
+    metadata_proxy_shared_secret = ${cfg.sharedMetadataSecret}
 
     notify_nova_on_port_status_changes = True
     notify_nova_on_port_data_changes = True
@@ -165,7 +163,13 @@ in {
           Neutron's services on other machines.
       '';
     };
-    
+
+    sharedMetadataSecret = mkOption {
+      default = "METADATA_SECRET";
+      description = "Shared secret to sign instance-id request";
+      example = "METADATA_SECRET";
+    };
+
     publicInterface = mkOption {
       default = "eth0";
       description = "The pysical interface name used by the linuxbridge agent";
@@ -177,6 +181,7 @@ in {
       description = "The username of the nova service tenant";
       example = "nova";
     };
+
     novaServicePassword = mkOption {
       default = "nova";
       description = "The password of the nova service user";
