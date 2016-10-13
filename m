From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] openstack: service credentials variabilized
Date: Thu, 13 Oct 2016 20:29:49 +0000
Message-ID: <19529.patch.35d1bbd154bc@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/35d1bbd154bce8528fc6b2b81b5d02f97912eed2
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/glance.nix  | 19 +++++++++---
 nixos/modules/virtualisation/neutron.nix | 38 +++++++++++++++++++-----
 nixos/modules/virtualisation/nova.nix    | 34 +++++++++++++++++----
 3 files changed, 73 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
index 54c34c71871a..97ed6305f2a0 100644
--- a/nixos/modules/virtualisation/glance.nix
+++ b/nixos/modules/virtualisation/glance.nix
@@ -16,8 +16,8 @@ let
     project_name = service
     project_domain_id = default
     user_domain_id = default
-    username = glance
-    password = asdasd
+    username = ${cfg.serviceUsername}
+    password = ${cfg.servicePassword}
 
     [glance_store]
     default_store = file
@@ -63,6 +63,17 @@ in {
       '';
     };
 
+    serviceUsername = mkOption {
+      default = "glance";
+      description = "The username used for the glance service tenant";
+      example = "glance";
+    };
+    servicePassword = mkOption {
+      default = "glance";
+      description = "The password of the glance service user";
+      example = "glance";
+    };
+
     dbHost = mkOption {
       default = "localhost";
       description = "The location of the database server";
@@ -164,8 +175,8 @@ in {
 	    ID=$(keystone service-get glance | awk '/ id / { print $4 }')
 	    keystone endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9292 --adminurl http://localhost:9292 --publicurl http://${cfg.endpointPublic}:9292
 
-	    keystone user-create --name glance --tenant service --pass asdasd
-	    keystone user-role-add --tenant service --user glance --role admin
+	    keystone user-create --name ${cfg.serviceUsername} --tenant service --pass ${cfg.servicePassword}
+	    keystone user-role-add --tenant service --user ${cfg.serviceUsername} --role admin
         fi
         '';
       serviceConfig = {
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index 6eef6d799846..c6fc5205d48a 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -78,8 +78,8 @@ let
     notify_nova_on_port_status_changes = True
     notify_nova_on_port_data_changes = True
     nova_url = http://localhost:8774/v2
-    nova_admin_username = nova
-    nova_admin_password = asdasd
+    nova_admin_username = ${cfg.novaServiceUsername}
+    nova_admin_password = ${cfg.novaServicePassword}
     nova_admin_auth_url = http://localhost:35357/v2.0
 
     api_paste_config = ${package_set}/etc/neutron/api-paste.ini
@@ -89,8 +89,8 @@ let
     project_domain_id = default
     project_name = service
     user_domain_id = default
-    password = asdasd
-    username = nova
+    password = ${cfg.novaServicePassword}
+    username = ${cfg.novaServiceUsername}
     auth_url = http://localhost:35357
     auth_plugin = password
 
@@ -104,8 +104,8 @@ let
     project_name = service
     project_domain_id = default
     user_domain_id = default
-    username = neutron
-    password = asdasd
+    username = ${cfg.serviceUsername}
+    password = ${cfg.servicePassword}
 
     [database]
     connection = mysql://neutron:${cfg.dbPassword}@${cfg.dbHost}/neutron
@@ -168,6 +168,28 @@ in {
       '';
     };
     
+    novaServiceUsername = mkOption {
+      default = "nova";
+      description = "The username of the nova service tenant";
+      example = "nova";
+    };
+    novaServicePassword = mkOption {
+      default = "nova";
+      description = "The password of the nova service user";
+      example = "nova";
+    };
+
+    serviceUsername = mkOption {
+      default = "neutron";
+      description = "The username used for the neutron service tenant";
+      example = "neutron";
+    };
+    servicePassword = mkOption {
+      default = "neutron";
+      description = "The password of the neutron service user";
+      example = "neutron";
+    };
+
     dbHost = mkOption {
       default = "localhost";
       description = "The location of the database server";
@@ -276,8 +298,8 @@ in {
 	    ID=$(keystone service-get neutron | awk '/ id / { print $4 }')
 	    keystone endpoint-create --region RegionOne --service $ID --internalurl http://localhost:9696 --adminurl http://localhost:9696 --publicurl http://${cfg.endpointPublic}:9696
 
-	    keystone user-create --name neutron --tenant service --pass asdasd
-	    keystone user-role-add --tenant service --user neutron --role admin
+	    keystone user-create --name ${cfg.serviceUsername} --tenant service --pass ${cfg.servicePassword}
+	    keystone user-role-add --tenant service --user ${cfg.serviceUsername} --role admin
         fi
         '';
       serviceConfig = {
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index 5cefe2d24df2..090fa9d9f665 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -71,13 +71,13 @@ let
     project_name = service
     project_domain_id = default
     user_domain_id = default
-    username = nova
-    password = asdasd
+    username = ${cfg.serviceUsername}
+    password = ${cfg.serviceUsername}
 
     [neutron]
     url=http://localhost:9696
-    admin_username = neutron
-    admin_password = asdasd
+    admin_username = {cfg.neutronServiceUsername}
+    admin_password = {cfg.neutronServicePassword}
     admin_tenant_name = service
     admin_auth_url = http://localhost:5000/v2.0
     auth_strategy = keystone
@@ -152,6 +152,28 @@ in {
           '';
       };
 
+      neutronServiceUsername = mkOption {
+        default = "neutron";
+        description = "The username of the neutron service tenant";
+        example = "neutron";
+      };
+      neutronServicePassword = mkOption {
+        default = "neutron";
+        description = "The password of the neutron service user";
+        example = "neutron";
+      };
+
+      serviceUsername = mkOption {
+        default = "nova";
+        description = "The username used for the nova service tenant";
+        example = "nova";
+      };
+      servicePassword = mkOption {
+        default = "nova";
+        description = "The password of the nova service user";
+        example = "nova";
+      };
+
       dbHost = mkOption {
         default = "localhost";
         description = "The location of the database server";
@@ -277,8 +299,8 @@ in {
 	    ID=$(keystone service-get nova | awk '/ id / { print $4 }')
 	    keystone endpoint-create --region RegionOne --service $ID --internalurl 'http://localhost:8774/v2/%(tenant_id)s' --adminurl 'http://localhost:8774/v2/%(tenant_id)s' --publicurl 'http://${cfg.endpointPublic}:8774/v2/%(tenant_id)s'
 
-	    keystone user-create --name nova --tenant service --pass asdasd
-	    keystone user-role-add --tenant service --user nova --role admin
+	    keystone user-create --name ${cfg.serviceUsername} --tenant service --pass ${cfg.servicePassword}
+	    keystone user-role-add --tenant service --user ${cfg.serviceUsername} --role admin
         fi
         '';
       path = with pkgs; [ cfg.package mysql openssl config.programs.ssh.package "/var/setuid-wrappers/" pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk pkgs.iptables ];
