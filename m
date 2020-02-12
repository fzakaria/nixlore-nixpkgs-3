From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] nixos/tests/ceph: Perl test fixup for 3 osds
Date: Wed, 12 Feb 2020 03:04:03 +0000
Message-ID: <79886.patch.73475e966489@nixpkgs.nixlore.dev>
In-Reply-To: <79886@nixpkgs.nixlore.dev>
References: <79886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79886/commits/73475e96648935ec6299b17a36f4eb56137db056
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ceph-multi-node.nix  | 53 +++++++++++++++++++++++++++++---
 nixos/tests/ceph-single-node.nix | 28 ++++++++++++-----
 2 files changed, 69 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
index a42d2b87c4a4..667085f53f09 100644
--- a/nixos/tests/ceph-multi-node.nix
+++ b/nixos/tests/ceph-multi-node.nix
@@ -87,6 +87,22 @@ let
       daemons = [ "1" ];
     };
   }; };
+
+  networkOsd2 = {
+    dhcpcd.enable = false;
+    interfaces.eth1.ipv4.addresses = pkgs.lib.mkOverride 0 [
+      { address = "192.168.1.4"; prefixLength = 24; }
+    ];
+    firewall = {
+      allowedTCPPortRanges = [ { from = 6800; to = 7300; } ];
+    };
+  };
+  cephConfigOsd2 = generateCephConfig { daemonConfig = {
+    osd = {
+      enable = true;
+      daemons = [ "2" ];
+    };
+  }; };
 in {
   name = "basic-multi-node-ceph-cluster";
   meta = with pkgs.stdenv.lib.maintainers; {
@@ -97,6 +113,7 @@ in {
     monA = generateHost { pkgs = pkgs; cephConfig = cephConfigMonA; networkConfig = networkMonA; };
     osd0 = generateHost { pkgs = pkgs; cephConfig = cephConfigOsd0; networkConfig = networkOsd0; };
     osd1 = generateHost { pkgs = pkgs; cephConfig = cephConfigOsd1; networkConfig = networkOsd1; };
+    osd2 = generateHost { pkgs = pkgs; cephConfig = cephConfigOsd2; networkConfig = networkOsd2; };
   };
 
   testScript = { ... }: ''
@@ -105,6 +122,7 @@ in {
     $monA->waitForUnit("network.target");
     $osd0->waitForUnit("network.target");
     $osd1->waitForUnit("network.target");
+    $osd2->waitForUnit("network.target");
 
     # Create the ceph-related directories
     $monA->mustSucceed(
@@ -126,6 +144,12 @@ in {
       "mkdir -p /etc/ceph",
       "chown ceph:ceph -R /etc/ceph"
     );
+    $osd2->mustSucceed(
+      "mkdir -p /var/lib/ceph/osd/ceph-2",
+      "chown ceph:ceph -R /var/lib/ceph/",
+      "mkdir -p /etc/ceph",
+      "chown ceph:ceph -R /etc/ceph"
+    );
 
     # Bootstrap ceph-mon daemon
     $monA->mustSucceed(
@@ -155,14 +179,17 @@ in {
     # Send the admin keyring to the OSD machines
     $osd0->mustSucceed("nc -vlkN 6800 > /etc/ceph/ceph.client.admin.keyring &");
     $osd1->mustSucceed("nc -vlkN 6800 > /etc/ceph/ceph.client.admin.keyring &");
+    $osd2->mustSucceed("nc -vlkN 6800 > /etc/ceph/ceph.client.admin.keyring &");
     $osd0->waitForOpenPort("6800");
     $osd1->waitForOpenPort("6800");
+    $osd2->waitForOpenPort("6800");
     $monA->mustSucceed(
       "nc 192.168.1.2 6800 < /etc/ceph/ceph.client.admin.keyring",
-      "nc 192.168.1.3 6800 < /etc/ceph/ceph.client.admin.keyring"
+      "nc 192.168.1.3 6800 < /etc/ceph/ceph.client.admin.keyring",
+      "nc 192.168.1.4 6800 < /etc/ceph/ceph.client.admin.keyring"
     );
 
-    # Bootstrap both OSDs
+    # Bootstrap OSDs
     $osd0->mustSucceed(
       "mkfs.xfs /dev/vdb",
       "mount /dev/vdb /var/lib/ceph/osd/ceph-0",
@@ -175,6 +202,12 @@ in {
       "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-1/keyring --name osd.1 --add-key AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==",
       "echo '{\"cephx_secret\": \"AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==\"}' | ceph osd new 5e97a838-85b6-43b0-8950-cb56d554d1e5 -i -"
     );
+    $osd2->mustSucceed(
+      "mkfs.xfs /dev/vdb",
+      "mount /dev/vdb /var/lib/ceph/osd/ceph-2",
+      "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-2/keyring --name osd.2 --add-key AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==",
+      "echo '{\"cephx_secret\": \"AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==\"}' | ceph osd new ea999274-13d0-4dd5-9af9-ad25a324f72f -i -"
+    );
 
     # Initialize the OSDs with regular filestore
     $osd0->mustSucceed(
@@ -187,7 +220,12 @@ in {
       "chown -R ceph:ceph /var/lib/ceph/osd",
       "systemctl start ceph-osd-1"
     );
-    $monA->waitUntilSucceeds("ceph osd stat | grep -e '2 osds: 2 up[^,]*, 2 in'");
+    $osd2->mustSucceed(
+      "ceph-osd -i 2 --mkfs --osd-uuid ea999274-13d0-4dd5-9af9-ad25a324f72f",
+      "chown -R ceph:ceph /var/lib/ceph/osd",
+      "systemctl start ceph-osd-2"
+    );
+    $monA->waitUntilSucceeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'");
     $monA->waitUntilSucceeds("ceph -s | grep 'mgr: a(active,'");
     $monA->waitUntilSucceeds("ceph -s | grep 'HEALTH_OK'");
 
@@ -195,7 +233,9 @@ in {
       "ceph osd pool create multi-node-test 100 100",
       "ceph osd pool ls | grep 'multi-node-test'",
       "ceph osd pool rename multi-node-test multi-node-other-test",
-      "ceph osd pool ls | grep 'multi-node-other-test'",
+      "ceph osd pool ls | grep 'multi-node-other-test'"
+    );
+    $monA->waitUntilSucceeds(
       "ceph -s | grep '1 pools, 100 pgs'",
       "ceph osd pool set multi-node-other-test size 2"
     );
@@ -209,6 +249,7 @@ in {
     # As we disable the target in the config, we still want to test that it works as intended
     $osd0->mustSucceed("systemctl stop ceph-osd-0");
     $osd1->mustSucceed("systemctl stop ceph-osd-1");
+    $osd2->mustSucceed("systemctl stop ceph-osd-2");
     $monA->mustSucceed(
       "systemctl stop ceph-mgr-a",
       "systemctl stop ceph-mon-a"
@@ -221,10 +262,12 @@ in {
     $osd0->waitForUnit("ceph-osd-0");
     $osd1->succeed("systemctl start ceph.target");
     $osd1->waitForUnit("ceph-osd-1");
+    $osd2->succeed("systemctl start ceph.target");
+    $osd2->waitForUnit("ceph-osd-2");
     
     $monA->succeed("ceph -s | grep 'mon: 1 daemons'");
     $monA->waitUntilSucceeds("ceph -s | grep 'quorum a'");
-    $monA->waitUntilSucceeds("ceph osd stat | grep -e '2 osds: 2 up[^,]*, 2 in'");
+    $monA->waitUntilSucceeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'");
     $monA->waitUntilSucceeds("ceph -s | grep 'mgr: a(active,'");
     $monA->waitUntilSucceeds("ceph -s | grep 'HEALTH_OK'");
   '';
diff --git a/nixos/tests/ceph-single-node.nix b/nixos/tests/ceph-single-node.nix
index 10b77cff5a31..556b6c27b491 100644
--- a/nixos/tests/ceph-single-node.nix
+++ b/nixos/tests/ceph-single-node.nix
@@ -17,6 +17,11 @@ let
       key = "AQBEEJNac00kExAAXEgy943BGyOpVH1LLlHafQ==";
       uuid = "5e97a838-85b6-43b0-8950-cb56d554d1e5";
     };
+    osd2 = {
+      name = "2";
+      key = "AQAdyhZeIaUlARAAGRoidDAmS6Vkp546UFEf5w==";
+      uuid = "ea999274-13d0-4dd5-9af9-ad25a324f72f";
+    };
   };
   generateCephConfig = { daemonConfig }: {
     enable = true;
@@ -30,7 +35,7 @@ let
   generateHost = { pkgs, cephConfig, networkConfig, ... }: {
     virtualisation = {
       memorySize = 512;
-      emptyDiskImages = [ 20480 20480 ];
+      emptyDiskImages = [ 20480 20480 20480 ];
       vlans = [ 1 ];
     };
 
@@ -68,7 +73,7 @@ let
     };
     osd = {
       enable = true;
-      daemons = [ cfg.osd0.name cfg.osd1.name ];
+      daemons = [ cfg.osd0.name cfg.osd1.name cfg.osd2.name ];
     };
   }; };
 
@@ -83,6 +88,7 @@ let
       "mkdir -p /var/lib/ceph/mon/ceph-${cfg.monA.name}",
       "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
       "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
+      "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
       "mkdir -p /etc/ceph",
       "chown ceph:ceph -R /etc/ceph",
       "chown ceph:ceph -R /var/lib/ceph/",
@@ -113,27 +119,33 @@ let
     $monA->waitUntilSucceeds("ceph -s | grep 'quorum ${cfg.monA.name}'");
     $monA->waitUntilSucceeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'");
 
-    # Bootstrap both OSDs
+    # Bootstrap OSDs
     $monA->mustSucceed(
       "mkfs.xfs /dev/vdb",
       "mkfs.xfs /dev/vdc",
+      "mkfs.xfs /dev/vdd",
       "mount /dev/vdb /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
       "mount /dev/vdc /var/lib/ceph/osd/ceph-${cfg.osd1.name}",
+      "mount /dev/vdd /var/lib/ceph/osd/ceph-${cfg.osd2.name}",
       "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd0.name}/keyring --name osd.${cfg.osd0.name} --add-key ${cfg.osd0.key}",
       "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd1.name}/keyring --name osd.${cfg.osd1.name} --add-key ${cfg.osd1.key}",
+      "ceph-authtool --create-keyring /var/lib/ceph/osd/ceph-${cfg.osd2.name}/keyring --name osd.${cfg.osd2.name} --add-key ${cfg.osd2.key}",
       "echo '{\"cephx_secret\": \"${cfg.osd0.key}\"}' | ceph osd new ${cfg.osd0.uuid} -i -",
-      "echo '{\"cephx_secret\": \"${cfg.osd1.key}\"}' | ceph osd new ${cfg.osd1.uuid} -i -"
+      "echo '{\"cephx_secret\": \"${cfg.osd1.key}\"}' | ceph osd new ${cfg.osd1.uuid} -i -",
+      "echo '{\"cephx_secret\": \"${cfg.osd2.key}\"}' | ceph osd new ${cfg.osd2.uuid} -i -"
     );
 
     # Initialize the OSDs with regular filestore
     $monA->mustSucceed(
       "ceph-osd -i ${cfg.osd0.name} --mkfs --osd-uuid ${cfg.osd0.uuid}",
       "ceph-osd -i ${cfg.osd1.name} --mkfs --osd-uuid ${cfg.osd1.uuid}",
+      "ceph-osd -i ${cfg.osd2.name} --mkfs --osd-uuid ${cfg.osd2.uuid}",
       "chown -R ceph:ceph /var/lib/ceph/osd",
       "systemctl start ceph-osd-${cfg.osd0.name}",
-      "systemctl start ceph-osd-${cfg.osd1.name}"
+      "systemctl start ceph-osd-${cfg.osd1.name}",
+      "systemctl start ceph-osd-${cfg.osd2.name}"
     );
-    $monA->waitUntilSucceeds("ceph osd stat | grep -e '2 osds: 2 up[^,]*, 2 in'");
+    $monA->waitUntilSucceeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'");
     $monA->waitUntilSucceeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'");
     $monA->waitUntilSucceeds("ceph -s | grep 'HEALTH_OK'");
 
@@ -163,6 +175,7 @@ let
     $monA->mustSucceed(
       "systemctl stop ceph-osd-${cfg.osd0.name}",
       "systemctl stop ceph-osd-${cfg.osd1.name}",
+      "systemctl stop ceph-osd-${cfg.osd2.name}",
       "systemctl stop ceph-mgr-${cfg.monA.name}",
       "systemctl stop ceph-mon-${cfg.monA.name}"
     );
@@ -172,10 +185,11 @@ let
     $monA->waitForUnit("ceph-mgr-${cfg.monA.name}");
     $monA->waitForUnit("ceph-osd-${cfg.osd0.name}");
     $monA->waitForUnit("ceph-osd-${cfg.osd1.name}");
+    $monA->waitForUnit("ceph-osd-${cfg.osd2.name}");
     
     $monA->succeed("ceph -s | grep 'mon: 1 daemons'");
     $monA->waitUntilSucceeds("ceph -s | grep 'quorum ${cfg.monA.name}'");
-    $monA->waitUntilSucceeds("ceph osd stat | grep -e '2 osds: 2 up[^,]*, 2 in'");
+    $monA->waitUntilSucceeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'");
     $monA->waitUntilSucceeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'");
     $monA->waitUntilSucceeds("ceph -s | grep 'HEALTH_OK'");
   '';
