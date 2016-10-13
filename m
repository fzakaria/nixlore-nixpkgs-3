From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] openstack: use env variables in bootstraping
Date: Thu, 13 Oct 2016 20:29:45 +0000
Message-ID: <19529.patch.14feba956cac@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/14feba956cac71cdc185c3dbefd41fab3744c4bd
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/glance.nix   | 17 ++++++++++------
 nixos/modules/virtualisation/keystone.nix | 24 ++++++++++++-----------
 nixos/modules/virtualisation/neutron.nix  | 17 ++++++++++------
 nixos/modules/virtualisation/nova.nix     | 17 ++++++++++------
 4 files changed, 46 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
index 4e270728d4ca..abd0bdb6e430 100644
--- a/nixos/modules/virtualisation/glance.nix
+++ b/nixos/modules/virtualisation/glance.nix
@@ -139,16 +139,21 @@ in {
             sleep 1
         done
 
+	export OS_AUTH_URL=http://localhost:5000/v2.0
+	export OS_USERNAME=${cfg.keystoneAdminUsername}
+	export OS_PASSWORD=${cfg.keystoneAdminPassword}
+	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
+
         # If the service glance doesn't exist, we consider glance is
         # not initialized
-        if ! keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get glance
+        if ! keystone service-get glance
         then
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-create --type image --name glance
-	    ID=$(keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get glance | awk '/ id / { print $4 }')
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9292 --adminurl http://localhost:9292 --publicurl http://${cfg.endpointPublic}:9292
+	    keystone service-create --type image --name glance
+	    ID=$(keystone service-get glance | awk '/ id / { print $4 }')
+	    keystone endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9292 --adminurl http://localhost:9292 --publicurl http://${cfg.endpointPublic}:9292
 
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-create --name glance --tenant service --pass asdasd
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-role-add --tenant service --user glance --role admin
+	    keystone user-create --name glance --tenant service --pass asdasd
+	    keystone user-role-add --tenant service --user glance --role admin
         fi
         '';
       serviceConfig = {
diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index 2b3faeec164e..2d822aadb2fc 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -143,20 +143,23 @@ in {
                 sleep 1
             done
 
+	    export OS_SERVICE_ENDPOINT=http://localhost:35357/v2.0
+	    export OS_SERVICE_TOKEN=SuperSecreteKeystoneToken
+
 	    # If the tenant service doesn't exist, we consider
 	    # keystone is not initialized
-	    if ! keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken tenant-get service
+	    if ! keystone tenant-get service
 	    then
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken tenant-create --name service
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken tenant-create --name ${cfg.keystoneAdminTenant}
+                keystone tenant-create --name service
+                keystone tenant-create --name ${cfg.keystoneAdminTenant}
                 # TODO: change password
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken user-create --name ${cfg.keystoneAdminUsername} --tenant ${cfg.keystoneAdminTenant} --pass ${cfg.keystoneAdminPassword}
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken role-create --name admin
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken role-create --name Member
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken user-role-add --tenant ${cfg.keystoneAdminTenant} --user ${cfg.keystoneAdminUsername} --role admin
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken service-create --type identity --name keystone
-                ID=$(keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken service-get keystone | awk '/ id / { print $4 }')
-                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken endpoint-create --region RegionOne --service $ID --publicurl http://{cfg.endpointPublic}:5000/v2.0 --adminurl http://localhost:35357/v2.0 --internalurl http://localhost:5000/v2.0
+                keystone user-create --name ${cfg.keystoneAdminUsername} --tenant ${cfg.keystoneAdminTenant} --pass ${cfg.keystoneAdminPassword}
+                keystone role-create --name admin
+                keystone role-create --name Member
+                keystone user-role-add --tenant ${cfg.keystoneAdminTenant} --user ${cfg.keystoneAdminUsername} --role admin
+                keystone service-create --type identity --name keystone
+                ID=$(keystone service-get keystone | awk '/ id / { print $4 }')
+                keystone endpoint-create --region RegionOne --service $ID --publicurl http://{cfg.endpointPublic}:5000/v2.0 --adminurl http://localhost:35357/v2.0 --internalurl http://localhost:5000/v2.0
             fi
 	'';
         serviceConfig = {
@@ -168,5 +171,4 @@ in {
         };
       };
   };
-
 }
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index 9a1f18f65356..46aba71b8894 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -251,16 +251,21 @@ in {
             sleep 1
         done
 
+	export OS_AUTH_URL=http://localhost:5000/v2.0
+	export OS_USERNAME=${cfg.keystoneAdminUsername}
+	export OS_PASSWORD=${cfg.keystoneAdminPassword}
+	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
+
         # If the service neutron doesn't exist, we consider neutron is
         # not initialized
-        if ! keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get neutron
+        if ! keystone service-get neutron
         then
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-create --type network --name neutron
-	    ID=$(keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get neutron | awk '/ id / { print $4 }')
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9696 --adminurl http://localhost:9696 --publicurl http://${cfg.endpointPublic}:9696
+	    keystone service-create --type network --name neutron
+	    ID=$(keystone service-get neutron | awk '/ id / { print $4 }')
+	    keystone endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9696 --adminurl http://localhost:9696 --publicurl http://${cfg.endpointPublic}:9696
 
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-create --name neutron --tenant service --pass asdasd
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-role-add --tenant service --user neutron --role admin
+	    keystone user-create --name neutron --tenant service --pass asdasd
+	    keystone user-role-add --tenant service --user neutron --role admin
         fi
         '';
       serviceConfig = {
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index 5f1ee9f95831..e6fcc2be328d 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -252,16 +252,21 @@ in {
             sleep 1
         done
 
+	export OS_AUTH_URL=http://localhost:5000/v2.0
+	export OS_USERNAME=${cfg.keystoneAdminUsername}
+	export OS_PASSWORD=${cfg.keystoneAdminPassword}
+	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
+
         # If the service nova doesn't exist, we consider nova
         # is not initialized
-        if ! keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get nova
+        if ! keystone service-get nova
         then
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-create --type compute --name nova
-	    ID=$(keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get nova | awk '/ id / { print $4 }')
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} endpoint-create --region RegionOne --service $ID --internalurl 'http://localhost:8774/v2/%(tenant_id)s' --adminurl 'http://localhost:8774/v2/%(tenant_id)s' --publicurl 'http://${cfg.endpointPublic}:8774/v2/%(tenant_id)s'
+	    keystone service-create --type compute --name nova
+	    ID=$(keystone service-get nova | awk '/ id / { print $4 }')
+	    keystone endpoint-create --region RegionOne --service $ID --internalurl 'http://localhost:8774/v2/%(tenant_id)s' --adminurl 'http://localhost:8774/v2/%(tenant_id)s' --publicurl 'http://${cfg.endpointPublic}:8774/v2/%(tenant_id)s'
 
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-create --name nova --tenant service --pass asdasd
-	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-role-add --tenant service --user nova --role admin
+	    keystone user-create --name nova --tenant service --pass asdasd
+	    keystone user-role-add --tenant service --user nova --role admin
         fi
         '';
       path = with pkgs; [ cfg.package mysql openssl config.programs.ssh.package "/var/setuid-wrappers/" pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk pkgs.iptables ];
