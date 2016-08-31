From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/59] slurm test: move to module
Date: Wed, 31 Aug 2016 05:14:42 +0000
Message-ID: <18142.patch.c10764eabb8a@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/c10764eabb8a3e4e8672c191b047de2441d71af6
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/computing/slurm/slurm.nix        |  4 +
 .../modules/services/computing/slurm/test.nix | 80 +++++++++++++++++++
 nixos/tests/slurm.nix                         | 80 -------------------
 3 files changed, 84 insertions(+), 80 deletions(-)
 create mode 100644 nixos/modules/services/computing/slurm/test.nix
 delete mode 100644 nixos/tests/slurm.nix

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index ee38a42199ee..47f3376a4d17 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -168,4 +168,8 @@ in
 
   };
 
+  meta.tests = {
+    slurm = ./test.nix;
+  };
+
 }
diff --git a/nixos/modules/services/computing/slurm/test.nix b/nixos/modules/services/computing/slurm/test.nix
new file mode 100644
index 000000000000..b7e1ffb2bc1b
--- /dev/null
+++ b/nixos/modules/services/computing/slurm/test.nix
@@ -0,0 +1,80 @@
+{ pkgs, ... }:
+let mungekey = "mungeverryweakkeybuteasytointegratoinatest";
+    slurmconfig = {
+      client.enable = true;
+      controlMachine = "control";
+      nodeName = ''
+        control
+        NodeName=node[1-3] CPUs=1 State=UNKNOWN
+      '';
+      partitionName = "debug Nodes=node[1-3] Default=YES MaxTime=INFINITE State=UP";
+    };
+in {
+  name = "slurm";
+
+  nodes =
+    let
+    computeNode =
+      { config, pkgs, ...}:
+      {
+        # TODO slrumd port and slurmctld port should be configurations and
+        # automatically allowed by the  firewall.
+        networking.firewall.enable = false;
+        services.munge.enable = true;
+        services.slurm = slurmconfig;
+      };
+    in {
+    control =
+      { config, pkgs, ...}:
+      {
+        networking.firewall.enable = false;
+        services.munge.enable = true;
+        services.slurm = {
+          server.enable = true;
+        } // slurmconfig;
+      };
+    node1 = computeNode;
+    node2 = computeNode;
+    node3 = computeNode;
+  };
+
+  testScript =
+  ''
+  startAll;
+
+  # Set up authentification across the cluster
+  foreach my $node (($control,$node1,$node2,$node3))
+  {
+    $node->waitForUnit("default.target");
+
+    $node->succeed("mkdir /etc/munge");
+    $node->succeed("echo '${mungekey}' > /etc/munge/munge.key");
+    $node->succeed("chmod 0400 /etc/munge/munge.key");
+    $node->succeed("systemctl restart munged");
+  }
+
+  # Restart the services since they have probably failed due to the munge init
+  # failure
+
+  subtest "can_start_slurmctld", sub {
+    $control->succeed("systemctl restart slurmctld");
+    $control->waitForUnit("slurmctld.service");
+  };
+
+  subtest "can_start_slurmd", sub {
+    foreach my $node (($control,$node1,$node2,$node3))
+    {
+      $node->succeed("systemctl restart slurmd.service");
+      $node->waitForUnit("slurmd");
+    }
+  };
+
+  # Test that the cluster work and can distribute jobs;
+
+  subtest "run_distributed_command", sub {
+    # Run `hostname` on 3 nodes of the partition (so on all the 3 nodes).
+    # The output must contain the 3 different names
+    $control->succeed("srun -N 3 hostname | sort | uniq | wc -l | xargs test 3 -eq");
+  };
+  '';
+}
diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
deleted file mode 100644
index b7e1ffb2bc1b..000000000000
--- a/nixos/tests/slurm.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ pkgs, ... }:
-let mungekey = "mungeverryweakkeybuteasytointegratoinatest";
-    slurmconfig = {
-      client.enable = true;
-      controlMachine = "control";
-      nodeName = ''
-        control
-        NodeName=node[1-3] CPUs=1 State=UNKNOWN
-      '';
-      partitionName = "debug Nodes=node[1-3] Default=YES MaxTime=INFINITE State=UP";
-    };
-in {
-  name = "slurm";
-
-  nodes =
-    let
-    computeNode =
-      { config, pkgs, ...}:
-      {
-        # TODO slrumd port and slurmctld port should be configurations and
-        # automatically allowed by the  firewall.
-        networking.firewall.enable = false;
-        services.munge.enable = true;
-        services.slurm = slurmconfig;
-      };
-    in {
-    control =
-      { config, pkgs, ...}:
-      {
-        networking.firewall.enable = false;
-        services.munge.enable = true;
-        services.slurm = {
-          server.enable = true;
-        } // slurmconfig;
-      };
-    node1 = computeNode;
-    node2 = computeNode;
-    node3 = computeNode;
-  };
-
-  testScript =
-  ''
-  startAll;
-
-  # Set up authentification across the cluster
-  foreach my $node (($control,$node1,$node2,$node3))
-  {
-    $node->waitForUnit("default.target");
-
-    $node->succeed("mkdir /etc/munge");
-    $node->succeed("echo '${mungekey}' > /etc/munge/munge.key");
-    $node->succeed("chmod 0400 /etc/munge/munge.key");
-    $node->succeed("systemctl restart munged");
-  }
-
-  # Restart the services since they have probably failed due to the munge init
-  # failure
-
-  subtest "can_start_slurmctld", sub {
-    $control->succeed("systemctl restart slurmctld");
-    $control->waitForUnit("slurmctld.service");
-  };
-
-  subtest "can_start_slurmd", sub {
-    foreach my $node (($control,$node1,$node2,$node3))
-    {
-      $node->succeed("systemctl restart slurmd.service");
-      $node->waitForUnit("slurmd");
-    }
-  };
-
-  # Test that the cluster work and can distribute jobs;
-
-  subtest "run_distributed_command", sub {
-    # Run `hostname` on 3 nodes of the partition (so on all the 3 nodes).
-    # The output must contain the 3 different names
-    $control->succeed("srun -N 3 hostname | sort | uniq | wc -l | xargs test 3 -eq");
-  };
-  '';
-}
