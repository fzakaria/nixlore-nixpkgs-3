From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] openstack: ensure keystone admin has been created
Date: Thu, 13 Oct 2016 20:29:53 +0000
Message-ID: <19529.patch.a12111340f62@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/a12111340f62e5a1f87c739c51c5e73b9eb73350
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes, neutron tries to create its service but keystone admin user
has not been created yet.
---
 nixos/modules/virtualisation/glance.nix  | 12 ++++++------
 nixos/modules/virtualisation/neutron.nix | 14 +++++++-------
 nixos/modules/virtualisation/nova.nix    | 12 ++++++------
 3 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
index 1c2753280b06..f604164745c9 100644
--- a/nixos/modules/virtualisation/glance.nix
+++ b/nixos/modules/virtualisation/glance.nix
@@ -142,9 +142,14 @@ in {
         ${cfg.package}/bin/glance-manage --config-file=${glanceApiConf} --config-file=${glanceRegistryConf} db_sync
       '';
       postStart = ''
+	export OS_AUTH_URL=http://localhost:5000/v2.0
+	export OS_USERNAME=${cfg.keystoneAdminUsername}
+	export OS_PASSWORD=${cfg.keystoneAdminPassword}
+	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
+
         # Wait until the keystone is available for use
         count=0
-        while ! curl -s  http://localhost:35357/v2.0 > /dev/null 
+        while ! keystone user-get ${cfg.keystoneAdminUsername} > /dev/null
         do
             if [ $count -eq 30 ]
             then
@@ -157,11 +162,6 @@ in {
             sleep 1
         done
 
-	export OS_AUTH_URL=http://localhost:5000/v2.0
-	export OS_USERNAME=${cfg.keystoneAdminUsername}
-	export OS_PASSWORD=${cfg.keystoneAdminPassword}
-	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
-
         # If the service glance doesn't exist, we consider glance is
         # not initialized
         if ! keystone service-get glance
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index d38a8f8372a7..d0816147bff3 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -44,7 +44,7 @@ let
 
     [linux_bridge]
     # TODO: changeme
-    physical_interface_mappings = public:enp0s2
+    physical_interface_mappings = public:${cfg.publicInterface}
 
     [vxlan]
     enable_vxlan = False
@@ -274,9 +274,14 @@ in {
         ${package_set}/bin/neutron-db-manage --config-file ${neutronConf} --config-file ${ml2PluginConf} upgrade head
       '';
       postStart = ''
+	export OS_AUTH_URL=http://localhost:5000/v2.0
+	export OS_USERNAME=${cfg.keystoneAdminUsername}
+	export OS_PASSWORD=${cfg.keystoneAdminPassword}
+	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
+
         # Wait until the keystone is available for use
         count=0
-        while ! curl -s  http://localhost:35357/v2.0 > /dev/null 
+        while ! keystone user-get ${cfg.keystoneAdminUsername} > /dev/null
         do
             if [ $count -eq 30 ]
             then
@@ -289,11 +294,6 @@ in {
             sleep 1
         done
 
-	export OS_AUTH_URL=http://localhost:5000/v2.0
-	export OS_USERNAME=${cfg.keystoneAdminUsername}
-	export OS_PASSWORD=${cfg.keystoneAdminPassword}
-	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
-
         # If the service neutron doesn't exist, we consider neutron is
         # not initialized
         if ! keystone service-get neutron
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index 4235abc30d70..735b12279b62 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -270,9 +270,14 @@ in {
         ${cfg.package}/bin/nova-manage --config-file=${novaConf} db sync
       '';
       postStart = ''
+	export OS_AUTH_URL=http://localhost:5000/v2.0
+	export OS_USERNAME=${cfg.keystoneAdminUsername}
+	export OS_PASSWORD=${cfg.keystoneAdminPassword}
+	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
+
         # Wait until the keystone is available for use
         count=0
-        while ! curl -s  http://localhost:35357/v2.0 > /dev/null 
+        while ! keystone user-get ${cfg.keystoneAdminUsername} > /dev/null
         do
             if [ $count -eq 30 ]
             then
@@ -285,11 +290,6 @@ in {
             sleep 1
         done
 
-	export OS_AUTH_URL=http://localhost:5000/v2.0
-	export OS_USERNAME=${cfg.keystoneAdminUsername}
-	export OS_PASSWORD=${cfg.keystoneAdminPassword}
-	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
-
         # If the service nova doesn't exist, we consider nova
         # is not initialized
         if ! keystone service-get nova
