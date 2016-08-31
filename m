From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/59] mesos test: move to module
Date: Wed, 31 Aug 2016 05:14:39 +0000
Message-ID: <18142.patch.cb2bbd8460ac@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/cb2bbd8460acdd88f178cd0604e0c6fb42dbfea5
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/mesos-master.nix |  4 +++
 nixos/modules/services/misc/tests/mesos.nix  | 32 ++++++++++++++++++++
 nixos/tests/mesos.nix                        | 32 --------------------
 3 files changed, 36 insertions(+), 32 deletions(-)
 create mode 100644 nixos/modules/services/misc/tests/mesos.nix
 delete mode 100644 nixos/tests/mesos.nix

diff --git a/nixos/modules/services/misc/mesos-master.nix b/nixos/modules/services/misc/mesos-master.nix
index 99583ebeebd5..4e83892be982 100644
--- a/nixos/modules/services/misc/mesos-master.nix
+++ b/nixos/modules/services/misc/mesos-master.nix
@@ -101,5 +101,9 @@ in {
     };
   };
 
+  meta.tests = {
+    mesos = ./tests/mesos.nix;
+  };
+
 }
 
diff --git a/nixos/modules/services/misc/tests/mesos.nix b/nixos/modules/services/misc/tests/mesos.nix
new file mode 100644
index 000000000000..86d425020488
--- /dev/null
+++ b/nixos/modules/services/misc/tests/mesos.nix
@@ -0,0 +1,32 @@
+{ pkgs, ...} : {
+  name = "simple";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  machine = { config, pkgs, ... }: {
+    services.zookeeper.enable = true;
+    virtualisation.docker.enable = true;
+    services.mesos = {
+      slave = {
+        enable = true;
+        master = "zk://localhost:2181/mesos";
+        attributes = {
+          tag1 = "foo";
+          tag2 = "bar";
+        };
+      };
+      master = {
+        enable = true;
+        zk = "zk://localhost:2181/mesos";
+      };
+    };
+  };
+
+  testScript =
+    ''
+      startAll;
+      $machine->waitForUnit("mesos-master.service");
+      $machine->waitForUnit("mesos-slave.service");
+    '';
+}
diff --git a/nixos/tests/mesos.nix b/nixos/tests/mesos.nix
deleted file mode 100644
index 86d425020488..000000000000
--- a/nixos/tests/mesos.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ pkgs, ...} : {
-  name = "simple";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  machine = { config, pkgs, ... }: {
-    services.zookeeper.enable = true;
-    virtualisation.docker.enable = true;
-    services.mesos = {
-      slave = {
-        enable = true;
-        master = "zk://localhost:2181/mesos";
-        attributes = {
-          tag1 = "foo";
-          tag2 = "bar";
-        };
-      };
-      master = {
-        enable = true;
-        zk = "zk://localhost:2181/mesos";
-      };
-    };
-  };
-
-  testScript =
-    ''
-      startAll;
-      $machine->waitForUnit("mesos-master.service");
-      $machine->waitForUnit("mesos-slave.service");
-    '';
-}
