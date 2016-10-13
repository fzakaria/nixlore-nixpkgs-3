From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] openstack: default provisionning for a ready to use mode
Date: Thu, 13 Oct 2016 20:29:41 +0000
Message-ID: <19529.patch.2afbb46c19b4@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/2afbb46c19b4398d77c58fe81277b92283f8fcc3
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/glance.nix   | 52 ++++++++++++++++++++++-
 nixos/modules/virtualisation/keystone.nix | 34 ++++++++++++++-
 nixos/modules/virtualisation/neutron.nix  | 51 +++++++++++++++++++++-
 nixos/modules/virtualisation/nova.nix     | 52 ++++++++++++++++++++++-
 4 files changed, 184 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
index 7eeb6855328c..ab2768c9db46 100644
--- a/nixos/modules/virtualisation/glance.nix
+++ b/nixos/modules/virtualisation/glance.nix
@@ -62,8 +62,28 @@ in {
         and use a database such as MySQL.
       '';
     };
-  };
+    
+    keystoneAdminUsername = mkOption {
+      type = types.str;
+      default = "admin";
+      description = ''
+      '';
+    };
+
+    keystoneAdminPassword = mkOption {
+      type = types.str;
+      default = "admin";
+      description = ''
+      '';
+    };
 
+    keystoneAdminTenant = mkOption {
+      type = types.str;
+      default = "admin";
+      description = ''
+      '';
+    };
+  };
 
   config = mkIf cfg.enableSingleNode {
     # Note: when changing the default, make it conditional on
@@ -82,7 +102,7 @@ in {
     systemd.services.glance-registry = {
       description = "OpenStack Glance Registry Daemon";
       after = [ "mysql.service" "network.target"];
-      path = [ cfg.package pkgs.mysql ];
+      path = [ cfg.package pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
         mkdir -m 775 -p /var/lib/glance/{images,scrubber,image_cache}
@@ -96,6 +116,34 @@ in {
         # Initialise the database
         ${cfg.package}/bin/glance-manage --config-file=${glanceApiConf} --config-file=${glanceRegistryConf} db_sync
       '';
+      postStart = ''
+        # Wait until the keystone is available for use
+        count=0
+        while ! curl -s  http://localhost:35357/v2.0 > /dev/null 
+        do
+            if [ $count -eq 30 ]
+            then
+                echo "Tried 30 times, giving up..."
+                exit 1
+            fi
+
+            echo "Keystone not yet started. Waiting for 1 second..."
+            count=$((count++))
+            sleep 1
+        done
+
+        # If the service glance doesn't exist, we consider glance is
+        # not initialized
+        if ! keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get glance
+        then
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-create --type image --name glance
+	    ID=$(keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get glance | awk '/ id / { print $4 }')
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9292 --adminurl http://localhost:9292 --publicurl http://localhost:9292
+
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-create --name glance --tenant service --pass asdasd
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-role-add --tenant service --user glance --role admin
+        fi
+        '';
       serviceConfig = {
         PermissionsStartOnly = true; # preStart must be run as root
         TimeoutStartSec = "600"; # 10min for initial db migrations
diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index ff6b58ffa38c..6c683014fd5e 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -82,7 +82,7 @@ in {
     systemd.services.keystone-all = {
         description = "OpenStack Keystone Daemon";
         after = [ "mysql.service" "network.target"];
-        path = [ cfg.package pkgs.mysql ];
+        path = [ cfg.package pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
         wantedBy = [ "multi-user.target" ];
         preStart = ''
           mkdir -m 755 -p /var/lib/keystone
@@ -98,6 +98,38 @@ in {
           # Set up the keystone's PKI infrastructure
           ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} pki_setup --keystone-user keystone --keystone-group keystone
         '';
+	postStart = ''
+	    # Wait until the keystone is available for use
+            count=0
+            while ! curl -s  http://localhost:35357/v2.0 > /dev/null 
+            do
+                if [ $count -eq 30 ]
+                then
+                    echo "Tried 30 times, giving up..."
+                    exit 1
+                fi
+
+                echo "Keystone not yet started. Waiting for 1 second..."
+                count=$((count++))
+                sleep 1
+            done
+
+	    # If the tenant service doesn't exist, we consider
+	    # keystone is not initialized
+	    if ! keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken tenant-get service
+	    then
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken tenant-create --name service
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken tenant-create --name admin
+                # TODO: change password
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken user-create --name admin --tenant admin --pass admin
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken role-create --name admin
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken role-create --name Member
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken user-role-add --tenant admin --user admin --role admin
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken service-create --type identity --name keystone
+                ID=$(keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken service-get keystone | awk '/ id / { print $4 }')
+                keystone --os-endpoint http://localhost:35357/v2.0 --os-token SuperSecreteKeystoneToken endpoint-create --region RegionOne --service $ID --publicurl http://localhost:5000/v2.0 --adminurl http://localhost:35357/v2.0 --internalurl http://localhost:5000/v2.0
+            fi
+	'';
         serviceConfig = {
           PermissionsStartOnly = true; # preStart must be run as root
           TimeoutStartSec = "600"; # 10min for initial db migrations
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index bb447fd80590..9f5c5b8799dc 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -166,6 +166,27 @@ in {
         and use a database such as MySQL.
       '';
     };
+    
+    keystoneAdminUsername = mkOption {
+      type = types.str;
+      default = "admin";
+      description = ''
+      '';
+    };
+
+    keystoneAdminPassword = mkOption {
+      type = types.str;
+      default = "admin";
+      description = ''
+      '';
+    };
+
+    keystoneAdminTenant = mkOption {
+      type = types.str;
+      default = "admin";
+      description = ''
+      '';
+    };
   };
 
 
@@ -192,7 +213,7 @@ in {
     systemd.services.neutron-server = {
       description = "OpenStack Neutron Daemon";
       after = [ "rabbitmq.service" "mysql.service" "network.target"];
-      path = [ package_set pkgs.mysql ];
+      path = [ package_set pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
         mkdir -p /var/lock/neutron /var/lib/neutron
@@ -206,6 +227,34 @@ in {
         # Initialise the database
         ${package_set}/bin/neutron-db-manage --config-file ${neutronConf} --config-file ${ml2PluginConf} upgrade head
       '';
+      postStart = ''
+        # Wait until the keystone is available for use
+        count=0
+        while ! curl -s  http://localhost:35357/v2.0 > /dev/null 
+        do
+            if [ $count -eq 30 ]
+            then
+                echo "Tried 30 times, giving up..."
+                exit 1
+            fi
+
+            echo "Keystone not yet started. Waiting for 1 second..."
+            count=$((count++))
+            sleep 1
+        done
+
+        # If the service neutron doesn't exist, we consider neutron is
+        # not initialized
+        if ! keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get neutron
+        then
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-create --type network --name neutron
+	    ID=$(keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get neutron | awk '/ id / { print $4 }')
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9696 --adminurl http://localhost:9696 --publicurl http://localhost:9696
+
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-create --name neutron --tenant service --pass asdasd
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-role-add --tenant service --user neutron --role admin
+        fi
+        '';
       serviceConfig = {
         TimeoutStartSec = "600"; # 10min for initial db migrations
         ExecStart = "${package_set}/bin/neutron-server --config-file=${neutronConf} --config-file=${ml2PluginConf}";
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index 7b12d064a52b..f04ce29ccec2 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -160,6 +160,28 @@ in {
             the main Nova configurlmation file.
           '';
       };
+          
+      keystoneAdminUsername = mkOption {
+        type = types.str;
+        default = "admin";
+        description = ''
+        '';
+      };
+
+      keystoneAdminPassword = mkOption {
+        type = types.str;
+        default = "admin";
+        description = ''
+        '';
+      };
+
+      keystoneAdminTenant = mkOption {
+        type = types.str;
+        default = "admin";
+        description = ''
+        '';
+      };
+
     };
   };
 
@@ -207,7 +229,35 @@ in {
         # Initialise the database
         ${cfg.package}/bin/nova-manage --config-file=${novaConf} db sync
       '';
-      path = with pkgs; [ cfg.package mysql openssl config.programs.ssh.package "/var/setuid-wrappers/" ];
+      postStart = ''
+        # Wait until the keystone is available for use
+        count=0
+        while ! curl -s  http://localhost:35357/v2.0 > /dev/null 
+        do
+            if [ $count -eq 30 ]
+            then
+                echo "Tried 30 times, giving up..."
+                exit 1
+            fi
+
+            echo "Keystone not yet started. Waiting for 1 second..."
+            count=$((count++))
+            sleep 1
+        done
+
+        # If the service nova doesn't exist, we consider nova
+        # is not initialized
+        if ! keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get nova
+        then
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-create --type compute --name nova
+	    ID=$(keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} service-get nova | awk '/ id / { print $4 }')
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} endpoint-create --region RegionOne --service $ID --internalurl 'http://localhost:8774/v2/%(tenant_id)s' --adminurl 'http://localhost:8774/v2/%(tenant_id)s' --publicurl 'http://localhost:8774/v2/%(tenant_id)s'
+
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-create --name nova --tenant service --pass asdasd
+	    keystone --os-auth-url http://localhost:5000/v2.0 --os-username ${cfg.keystoneAdminUsername} --os-password ${cfg.keystoneAdminPassword} --os-tenant-name ${cfg.keystoneAdminTenant} user-role-add --tenant service --user nova --role admin
+        fi
+        '';
+      path = with pkgs; [ cfg.package mysql openssl config.programs.ssh.package "/var/setuid-wrappers/" pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
       serviceConfig = {
         PermissionsStartOnly = true; # preStart must be run as root
         TimeoutStartSec = "900"; # 15min for initial db migrations
