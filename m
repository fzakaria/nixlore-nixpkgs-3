From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/ceph: Reduce RAM allocation for the test machines and change the sharing of the admin keyring to the shared directory instead of netcat
Date: Sun, 27 Oct 2019 14:05:18 +0000
Message-ID: <72094.patch.db0787c87aee@nixpkgs.nixlore.dev>
In-Reply-To: <72094@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094/commits/db0787c87aeecb9004fbab6323b222e98ecc1666
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ceph-multi-node.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
index a42d2b87c4a4..82cf5728e0ce 100644
--- a/nixos/tests/ceph-multi-node.nix
+++ b/nixos/tests/ceph-multi-node.nix
@@ -12,7 +12,7 @@ let
 
   generateHost = { pkgs, cephConfig, networkConfig, ... }: {
     virtualisation = {
-      memorySize = 1536;
+      memorySize = 512;
       emptyDiskImages = [ 20480 ];
       vlans = [ 1 ];
     };
@@ -153,14 +153,9 @@ in {
     $monA->waitUntilSucceeds("ceph -s | grep 'mgr: a(active,'");
 
     # Send the admin keyring to the OSD machines
-    $osd0->mustSucceed("nc -vlkN 6800 > /etc/ceph/ceph.client.admin.keyring &");
-    $osd1->mustSucceed("nc -vlkN 6800 > /etc/ceph/ceph.client.admin.keyring &");
-    $osd0->waitForOpenPort("6800");
-    $osd1->waitForOpenPort("6800");
-    $monA->mustSucceed(
-      "nc 192.168.1.2 6800 < /etc/ceph/ceph.client.admin.keyring",
-      "nc 192.168.1.3 6800 < /etc/ceph/ceph.client.admin.keyring"
-    );
+    $monA->mustSucceed("cp /etc/ceph/ceph.client.admin.keyring /tmp/shared");
+    $osd0->mustSucceed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph");
+    $osd1->mustSucceed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph");
 
     # Bootstrap both OSDs
     $osd0->mustSucceed(
