From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.cockroachdb: Port to python
Date: Thu, 13 Feb 2020 19:40:32 +0000
Message-ID: <80047.patch.7090e908cf7b@nixpkgs.nixlore.dev>
In-Reply-To: <80047@nixpkgs.nixlore.dev>
References: <80047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80047/commits/7090e908cf7b71fb0854ac2a62bcbbc2a88cfea1
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cockroachdb.nix | 61 +++++++++++++++++++------------------
 1 file changed, 32 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
index 496283fddc7b..10e174a7a3d0 100644
--- a/nixos/tests/cockroachdb.nix
+++ b/nixos/tests/cockroachdb.nix
@@ -65,12 +65,14 @@ let
 
       # Enable and configure Chrony, using the given virtualized clock passed
       # through by KVM.
-      services.chrony.enable = true;
-      services.chrony.servers = lib.mkForce [ ];
-      services.chrony.extraConfig = ''
-        refclock PHC /dev/ptp0 poll 2 prefer require refid KVM
-        makestep 0.1 3
-      '';
+      services.chrony = {
+        enable = true;
+        servers = lib.mkForce [ ];
+        extraConfig = ''
+          refclock PHC /dev/ptp0 poll 2 prefer require refid KVM
+          makestep 0.1 3
+        '';
+      };
 
       # Enable CockroachDB. In order to ensure that Chrony has performed its
       # first synchronization at boot-time (which may take ~10 seconds) before
@@ -81,12 +83,14 @@ let
       # Note that the default threshold for NTP-based skew in CockroachDB is
       # ~500ms by default, so making sure it's started *after* accurate time
       # synchronization is extremely important.
-      services.cockroachdb.enable = true;
-      services.cockroachdb.insecure = true;
-      services.cockroachdb.openPorts = true;
-      services.cockroachdb.locality = locality;
-      services.cockroachdb.listen.address = myAddr;
-      services.cockroachdb.join = lib.mkIf (joinNode != null) joinNode;
+      services.cockroachdb = {
+        enable = true;
+        insecure = true;
+        openPorts = true;
+        locality = locality;
+        listen.address = myAddr;
+        join = lib.mkIf (joinNode != null) joinNode;
+      };
 
       # Hold startup until Chrony has performed its first measurement (which
       # will probably result in a full timeskip, thanks to makestep)
@@ -95,10 +99,9 @@ let
       '';
     };
 
-in import ./make-test.nix ({ pkgs, ...} : {
+in import ./make-test-python.nix ({ pkgs, ...} : {
   name = "cockroachdb";
-  meta.maintainers = with pkgs.stdenv.lib.maintainers;
-    [ thoughtpolice ];
+  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ thoughtpolice ];
 
   nodes = {
     node1 = makeNode "country=us,region=east,dc=1"  "192.168.1.1" null;
@@ -106,21 +109,21 @@ in import ./make-test.nix ({ pkgs, ...} : {
     node3 = makeNode "country=eu,region=west,dc=2"  "192.168.1.3" "192.168.1.1";
   };
 
-  # NOTE: All the nodes must start in order and you must NOT use startAll, because
-  # there's otherwise no way to guarantee that node1 will start before the others try
-  # to join it.
+  # NOTE: All the nodes must start in order and you must NOT use startAll,
+  # because there's otherwise no way to guarantee that node1 will start before
+  # the others try to join it.
   testScript = ''
-    $node1->start;
-    $node1->waitForUnit("cockroachdb");
-
-    $node2->start;
-    $node2->waitForUnit("cockroachdb");
-
-    $node3->start;
-    $node3->waitForUnit("cockroachdb");
+    for node in node1, node2, node3:
+        node.start()
+        node.wait_for_unit("cockroachdb")
 
-    $node1->mustSucceed("cockroach sql --host=192.168.1.1 --insecure -e 'SHOW ALL CLUSTER SETTINGS' 2>&1");
-    $node1->mustSucceed("cockroach workload init bank 'postgresql://root\@192.168.1.1:26257?sslmode=disable'");
-    $node1->mustSucceed("cockroach workload run bank --duration=1m 'postgresql://root\@192.168.1.1:26257?sslmode=disable'");
+    node1.succeed(
+        "cockroach sql --host=192.168.1.1 --insecure -e "
+        + "'SHOW ALL CLUSTER SETTINGS' 2>&1",
+        "cockroach workload init bank "
+        + "'postgresql://root\@192.168.1.1:26257?sslmode=disable'",
+        "cockroach workload run bank --duration=1m "
+        + "'postgresql://root\@192.168.1.1:26257?sslmode=disable'",
+    )
   '';
 })
