From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] nixos/tests/openstack: ping the booted VM
Date: Thu, 13 Oct 2016 20:29:54 +0000
Message-ID: <19529.patch.67de1a862dfa@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/67de1a862dfa3770cd88db9352347f5d9cce09b1
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We added an interface that is used by the public network. This allows
us to ping a VM from the hypervisor.
---
 nixos/modules/virtualisation/nova.nix |   4 +-
 nixos/tests/openstack.nix             | 130 +++++++++++---------------
 2 files changed, 59 insertions(+), 75 deletions(-)

diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index 735b12279b62..dbc6dc5ad070 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -76,8 +76,8 @@ let
 
     [neutron]
     url=http://localhost:9696
-    admin_username = {cfg.neutronServiceUsername}
-    admin_password = {cfg.neutronServicePassword}
+    admin_username = ${cfg.neutronServiceUsername}
+    admin_password = ${cfg.neutronServicePassword}
     admin_tenant_name = service
     admin_auth_url = http://localhost:5000/v2.0
     auth_strategy = keystone
diff --git a/nixos/tests/openstack.nix b/nixos/tests/openstack.nix
index 9d956f5e357f..e80a525791d4 100644
--- a/nixos/tests/openstack.nix
+++ b/nixos/tests/openstack.nix
@@ -5,6 +5,7 @@ with import ../lib/qemu-flags.nix;
 with pkgs.lib;
 
 let
+  publicGatewayIp = "203.0.113.1";
   image =
     (import ../lib/eval-config.nix {
       inherit system;
@@ -21,93 +22,39 @@ let
         }
       ];
     }).config.system.build.novaImage;
+
   bootstrap_sh = pkgs.writeText "bootstrap-openstack.sh" ''
     set -xe
-    # Keystone
-    ## Create a temporary setup account
-    export OS_TOKEN=SuperSecreteKeystoneToken
-    export OS_URL=http://localhost:35357/v3
-    export OS_IDENTITY_API_VERSION=3
-
-    ## Register keystone service to itself
-    openstack service create --name keystone --description "OpenStack Identity" identity
-    openstack endpoint create --region RegionOne identity public http://localhost:5000/v2.0
-    openstack endpoint create --region RegionOne identity internal http://localhost:5000/v2.0
-    openstack endpoint create --region RegionOne identity admin http://controller:35357/v2.0
-
-    ## Create projects, users and roles for admin project
-    openstack project create --domain default --description "Admin Project" admin
-    openstack user create --domain default --password asdasd admin
-    openstack role create admin
-    openstack role add --project admin --user admin admin
-
-    ## Create service project
-    openstack project create --domain default --description "Service Project" service
-
-    ## Create projects, users and roles for service project
-    openstack project create --domain default --description "Demo Project" demo
-    openstack user create --domain default --password asdasd demo
-    openstack role create user
-    openstack role add --project demo --user demo user
 
-    ## Use adming login
-    unset OS_TOKEN
-    unset OS_URL
+    ## Use admin login
     export OS_PROJECT_DOMAIN_ID=default
     export OS_USER_DOMAIN_ID=default
     export OS_PROJECT_NAME=admin
     export OS_TENANT_NAME=admin
     export OS_USERNAME=admin
-    export OS_PASSWORD=asdasd
-    export OS_AUTH_URL=http://localhost:35357/v3
+    export OS_PASSWORD=admin
+    export OS_AUTH_URL=http://localhost:5000/v3
     export OS_IDENTITY_API_VERSION=3
     export OS_IMAGE_API_VERSION=2
 
-    ## Verify
+    ## Verify admin account
     openstack token issue
 
-    # Glance
-    openstack user create --domain default --password asdasd glance
-    openstack role add --project service --user glance admin
-    openstack service create --name glance --description "OpenStack Image service" image
-    openstack endpoint create --region RegionOne image public http://localhost:9292
-    openstack endpoint create --region RegionOne image internal http://localhost:9292
-    openstack endpoint create --region RegionOne image admin http://localhost:9292
-
-    ## Verify
-    glance image-create --name "nixos" --file ${image}/nixos.img --disk-format qcow2 --container-format bare --visibility public
-    glance image-list
-
-    # Nova
-    openstack user create --domain default --password asdasd nova
-    openstack role add --project service --user nova admin
-    openstack service create --name nova --description "OpenStack Compute" compute
-    openstack endpoint create --region RegionOne compute public http://localhost:8774/v2/%\(tenant_id\)s
-    openstack endpoint create --region RegionOne compute internal http://localhost:8774/v2/%\(tenant_id\)s
-    openstack endpoint create --region RegionOne compute admin http://localhost:8774/v2/%\(tenant_id\)s
-
-    ## Verify
-    nova service-list
-    nova endpoints
-    nova image-list
-
-    # Neutron
-    openstack user create --domain default --password asdasd neutron
-    openstack role add --project service --user neutron admin
-    openstack service create --name neutron --description "OpenStack Networking" network
-    openstack endpoint create --region RegionOne network public http://localhost:9696
-    openstack endpoint create --region RegionOne network internal http://localhost:9696
-    openstack endpoint create --region RegionOne network admin http://localhost:9696
-
-    ## Verify
+    ## Verify neutron
     neutron ext-list
     neutron agent-list
 
     # Create public network
-    neutron net-create public --shared --provider:physical_network public --provider:network_type flat
-    neutron subnet-create public 203.0.113.0/24 --name public --allocation-pool start=203.0.113.101,end=203.0.113.200 --dns-nameserver 8.8.8.8 --gateway 203.0.113.1
+    neutron net-create public --shared --router:external True --provider:physical_network public --provider:network_type flat
+    neutron subnet-create public 203.0.113.0/24 --name public --allocation-pool start=203.0.113.101,end=203.0.113.200 --dns-nameserver 8.8.8.8 --gateway ${publicGatewayIp}
+
+    ## Create projects, users and roles for demo project
+    openstack project create --domain default --description "Demo Project" demo
+    openstack user create --domain default --password asdasd demo
+    openstack role create user
+    openstack role add --project demo --user demo user
 
-    # Use Demo account
+    # Switch to Demo account
     export OS_PROJECT_DOMAIN_ID=default
     export OS_USER_DOMAIN_ID=default
     export OS_PROJECT_NAME=demo
@@ -118,6 +65,18 @@ let
     export OS_IDENTITY_API_VERSION=3
     export OS_IMAGE_API_VERSION=2
 
+    ## Verify demo account
+    openstack token issue
+
+    ## Add glance image
+    glance image-create --name "nixos" --file ${image}/nixos.img --disk-format qcow2 --container-format bare --visibility public
+    glance image-list
+
+    ## Verify nova
+    # nova service-list # Not allowed
+    nova endpoints
+    nova image-list
+
     # Launch an instance
     ssh-keygen -q -N "" -f id_rsa
     nova keypair-add --pub-key id_rsa.pub mykey
@@ -125,21 +84,39 @@ let
     nova secgroup-add-rule default icmp -1 -1 0.0.0.0/0
     nova secgroup-add-rule default tcp 22 22 0.0.0.0/0
     nova boot --flavor m1.tiny --image nixos --security-group default --key-name mykey public-instance
+
+    # TODO: should be moved out of here
+    ip route add 203.0.113.0/24 via 203.0.113.1
+
   '';
 in makeTest {
   nodes = {
     allinone = { config, pkgs, ... }:
     {
       virtualisation = {
-        keystone.enableSingleNode = true;
+        keystone.enable = true;
         glance.enableSingleNode = true;
         neutron.enableSingleNode = true;
+	neutron.publicInterface = "eth2";
         nova.enableSingleNode = true;
         # openstack needs 2G, 512M is for the nova VM
-        memorySize = 2560;
-        diskSize = 2 * 1024;
+	# memorySize = 2560; 
+        memorySize = 4096; # TODO: remove
+	
+        diskSize = 4 * 1024;
+	qemu.networkingOptions = [
+            "-net nic,vlan=0,model=virtio"
+            "-net user,vlan=0,hostfwd=tcp::2222-:22\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
+	    # We use it for the neutron public interface
+	    "-net nic,vlan=0,model=virtio"
+
+          ];
       };
 
+      networking.interfaces.eth2.ip4 = [ { address = publicGatewayIp; prefixLength = 32; } ];
+      # We should add the route here
+      # ip route add 203.0.113.0/24 via 203.0.113.1
+
       boot.kernel.sysctl = {
         "net.bridge.bridge-nf-call-arptables" = 1;
         "net.bridge.bridge-nf-call-iptables" = 1;
@@ -149,12 +126,16 @@ in makeTest {
       };
       boot.kernelModules = [ "br_netfilter" ];
 
+      nixpkgs.config.allowBroken = true; 
+
       networking.extraHosts = ''
         127.0.0.1 controller
       '';
 
       environment.systemPackages = with pkgs.pythonPackages; with pkgs; [
         openstackclient novaclient glanceclient keystoneclient neutronclient
+	# TODO REMOVE
+	pkgs.tcpdump pkgs.bridge_utils
         # https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-159341755
         # TODO: patch monotonic
         binutils gcc
@@ -173,6 +154,9 @@ in makeTest {
     $allinone->succeed("cat ${bootstrap_sh} > bootstrap.sh");
     $allinone->succeed("chmod +x bootstrap.sh");
     $allinone->succeed("source ./bootstrap.sh");
-    $allinone->waitUntilSucceeds("OS_PROJECT_DOMAIN_ID=default OS_USER_DOMAIN_ID=default OS_PROJECT_NAME=demo OS_TENANT_NAME=demo OS_USERNAME=demo OS_PASSWORD=asdasd OS_AUTH_URL=http://localhost:5000/v3 nova list") =~ /ACTIVE/;
+    $allinone->waitUntilSucceeds("OS_PROJECT_DOMAIN_ID=default OS_USER_DOMAIN_ID=default OS_PROJECT_NAME=admin OS_TENANT_NAME=admin OS_USERNAME=admin OS_PASSWORD=admin OS_AUTH_URL=http://localhost:5000/v3 nova list") =~ /ACTIVE/;
+    $allinone->waitUntilSucceeds("ping -c 1 203.0.113.102");
+
+
   '';
 }
