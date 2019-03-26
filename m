From: "Jaka Hudoklin" <jaka@gatehub.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: add local path provisioner addon
Date: Tue, 26 Mar 2019 09:59:53 +0000
Message-ID: <58346.patch.d1b46c276148@nixpkgs.nixlore.dev>
In-Reply-To: <58346@nixpkgs.nixlore.dev>
References: <58346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58346/commits/d1b46c2761486082f31c04ba5d1ad322384d0715
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 ...ange-ImagePullPolicy-to-IfNotPresent.patch |  30 ++
 .../addons/local-path-provisioner.nix         | 271 ++++++++++++++++++
 3 files changed, 302 insertions(+)
 create mode 100644 nixos/modules/services/cluster/kubernetes/addons/0001-Change-ImagePullPolicy-to-IfNotPresent.patch
 create mode 100644 nixos/modules/services/cluster/kubernetes/addons/local-path-provisioner.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b2f2c1ac8cbc..7d442cbc8968 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -200,6 +200,7 @@
   ./services/cluster/hadoop/default.nix
   ./services/cluster/kubernetes/addons/dns.nix
   ./services/cluster/kubernetes/addons/dashboard.nix
+  ./services/cluster/kubernetes/addons/local-path-provisioner.nix
   ./services/cluster/kubernetes/addon-manager.nix
   ./services/cluster/kubernetes/apiserver.nix
   ./services/cluster/kubernetes/controller-manager.nix
diff --git a/nixos/modules/services/cluster/kubernetes/addons/0001-Change-ImagePullPolicy-to-IfNotPresent.patch b/nixos/modules/services/cluster/kubernetes/addons/0001-Change-ImagePullPolicy-to-IfNotPresent.patch
new file mode 100644
index 000000000000..479736f4acc4
--- /dev/null
+++ b/nixos/modules/services/cluster/kubernetes/addons/0001-Change-ImagePullPolicy-to-IfNotPresent.patch
@@ -0,0 +1,30 @@
+From e548aa2074f03bc4ea07c53a5c1fc9f44dc73e62 Mon Sep 17 00:00:00 2001
+From: Jaka Hudoklin <jaka@gatehub.net>
+Date: Tue, 19 Mar 2019 13:23:44 +0100
+Subject: [PATCH] Change ImagePullPolicy to IfNotPresent
+
+---
+ provisioner.go | 7 ++++---
+ 1 file changed, 4 insertions(+), 3 deletions(-)
+
+diff --git a/provisioner.go b/provisioner.go
+index dd408a4..989d84a 100644
+--- a/provisioner.go
++++ b/provisioner.go
+@@ -325,9 +325,10 @@ func (p *LocalPathProvisioner) createHelperPod(action ActionType, cmdsForPath []
+ 			NodeName:      node,
+ 			Containers: []v1.Container{
+ 				{
+-					Name:    "local-path-" + string(action),
+-					Image:   p.helperImage,
+-					Command: append(cmdsForPath, filepath.Join("/data/", volumeDir)),
++					Name:            "local-path-" + string(action),
++					Image:           p.helperImage,
++					ImagePullPolicy: "IfNotPresent",
++					Command:         append(cmdsForPath, filepath.Join("/data/", volumeDir)),
+ 					VolumeMounts: []v1.VolumeMount{
+ 						{
+ 							Name:      "data",
+-- 
+2.19.2
+
diff --git a/nixos/modules/services/cluster/kubernetes/addons/local-path-provisioner.nix b/nixos/modules/services/cluster/kubernetes/addons/local-path-provisioner.nix
new file mode 100644
index 000000000000..48a77387d547
--- /dev/null
+++ b/nixos/modules/services/cluster/kubernetes/addons/local-path-provisioner.nix
@@ -0,0 +1,271 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.kubernetes.addons.local-path-provisioner;
+
+  helperImage = pkgs.dockerTools.buildLayeredImage {
+    name = "busybox";
+    contents = [ pkgs.busybox ];
+  };
+
+  package = pkgs.buildGoPackage rec {
+    name = "local-path-provisioner-${version}";
+    version = "0.0.5";
+    src = pkgs.fetchFromGitHub {
+      owner = "rancher";
+      repo = "local-path-provisioner";
+      rev = "v${version}";
+      sha256 = "1bvk8w3avd4v824jcnpr0w7z93b6awdqsc31y5lnh3dcc3apjpp6";
+    };
+    patches = [ ./0001-Change-ImagePullPolicy-to-IfNotPresent.patch ];
+    goPackagePath = "github.com/rancher/local-path-provisioner";
+  };
+
+  image = pkgs.dockerTools.buildLayeredImage {
+    name = "local-path-provisioner";
+    contents = [ package ];
+    extraCommands = ''
+      mkdir tmp
+      chmod 1777 tmp
+    '';
+  };
+in {
+  options.services.kubernetes.addons.local-path-provisioner = {
+    enable = mkEnableOption "kubernetes local-path-provisioner addon";
+
+    image = mkOption {
+      description = "Docker image to seed for the CoreDNS container.";
+      type = types.package;
+      default = image;
+    };
+
+    storageClass = {
+      name = mkOption {
+        description = "Name of the storage class";
+        type = types.str;
+        default = "local-path";
+      };
+
+      isDefault = mkOption {
+        description = "Whether this is a default storage class";
+        type = types.bool;
+        default = true;
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.kubernetes.kubelet.seedDockerImages = [ cfg.image helperImage ];
+
+    services.kubernetes.addonManager.bootstrapAddons = {
+      local-path-provisioner-cr = {
+        apiVersion = "rbac.authorization.k8s.io/v1beta1";
+        kind = "ClusterRole";
+        metadata = {
+          labels = {
+            "addonmanager.kubernetes.io/mode" = "Reconcile";
+            "k8s-app" = "local-path-provisioner";
+            "kubernetes.io/cluster-service" = "true";
+            "kubernetes.io/bootstrapping" = "rbac-defaults";
+          };
+          name = "system:local-path-provisioner";
+        };
+        rules = [
+          {
+            apiGroups = [ "" ];
+            resources = [ "nodes" "persistentvolumeclaims" ];
+            verbs = [  "get" "list" "watch" ];
+          }
+          {
+            apiGroups = [ "" ];
+            resources = [ "endpoints" "persistentvolumes" "pods" ];
+            verbs = [ "*" ];
+          }
+          {
+            apiGroups = [ "" ];
+            resources = [ "events" ];
+            verbs = [ "create" "patch" ];
+          }
+          {
+            apiGroups = [ "storage.k8s.io" ];
+            resources = [ "storageclasses" ];
+            verbs = [ "get" "list" "watch" ];
+          }
+        ];
+      };
+
+      local-path-provisioner-crb = {
+        apiVersion = "rbac.authorization.k8s.io/v1beta1";
+        kind = "ClusterRoleBinding";
+        metadata = {
+          annotations = {
+            "rbac.authorization.kubernetes.io/autoupdate" = "true";
+          };
+          labels = {
+            "addonmanager.kubernetes.io/mode" = "Reconcile";
+            "k8s-app" = "local-path-provisioner";
+            "kubernetes.io/cluster-service" = "true";
+            "kubernetes.io/bootstrapping" = "rbac-defaults";
+          };
+          name = "system:local-path-provisioner";
+        };
+        roleRef = {
+          apiGroup = "rbac.authorization.k8s.io";
+          kind = "ClusterRole";
+          name = "system:local-path-provisioner";
+        };
+        subjects = [
+          {
+            kind = "ServiceAccount";
+            name = "local-path-provisioner";
+            namespace = "kube-system";
+          }
+        ];
+      };
+
+      local-path-provisioner-sc = {
+        apiVersion = "storage.k8s.io/v1";
+        kind = "StorageClass";
+        metadata = {
+          name = cfg.storageClass.name;
+          namespace = "kube-system";
+          labels = {
+            "addonmanager.kubernetes.io/mode" = "Reconcile";
+            "k8s-app" = "local-path-provisioner";
+            "kubernetes.io/cluster-service" = "true";
+            "kubernetes.io/name" = "local-path-provisioner";
+          };
+          annotations = {
+            "storageclass.kubernetes.io/is-default-class" = if cfg.storageClass.isDefault then "true" else "false";
+          };
+        };
+        provisioner = "rancher.io/local-path";
+        volumeBindingMode = "WaitForFirstConsumer";
+        reclaimPolicy = "Delete";
+      };
+    };
+
+    services.kubernetes.addonManager.addons = {
+      local-path-provisioner-sa = {
+        apiVersion = "v1";
+        kind = "ServiceAccount";
+        metadata = {
+          labels = {
+            "addonmanager.kubernetes.io/mode" = "Reconcile";
+            "k8s-app" = "local-path-provisioner";
+            "kubernetes.io/cluster-service" = "true";
+          };
+          name = "local-path-provisioner";
+          namespace = "kube-system";
+        };
+      };
+
+      local-path-provisioner-cm = {
+        apiVersion = "v1";
+        kind = "ConfigMap";
+        metadata = {
+          labels = {
+            "addonmanager.kubernetes.io/mode" = "Reconcile";
+            "k8s-app" = "local-path-provisioner";
+            "kubernetes.io/cluster-service" = "true";
+          };
+          name = "local-path-provisioner";
+          namespace = "kube-system";
+        };
+        data = {
+          "config.json" = builtins.toJSON {
+            nodePathMap = [{
+              node = "DEFAULT_PATH_FOR_NON_LISTED_NODES";
+              paths = ["/opt/local-path-provisioner"];
+            }];
+          };
+        };
+      };
+
+      local-path-provisioner-deploy = {
+        apiVersion = "extensions/v1beta1";
+        kind = "Deployment";
+        metadata = {
+          labels = {
+            "addonmanager.kubernetes.io/mode" = "Reconcile";
+            "k8s-app" = "local-path-provisioner";
+            "kubernetes.io/cluster-service" = "true";
+            "kubernetes.io/name" = "local-path-provisioner";
+          };
+          name = "local-path-provisioner";
+          namespace = "kube-system";
+        };
+        spec = {
+          replicas = 1;
+          selector = {
+            matchLabels.k8s-app = "local-path-provisioner";
+          };
+          template = {
+            metadata = {
+              labels = {
+                k8s-app = "local-path-provisioner";
+              };
+            };
+            spec = {
+              containers = [
+                {
+                  command = [
+                    "local-path-provisioner"
+                    "--debug"
+                    "start"
+                    "--config"
+                    "/etc/config/config.json"
+                    "--namespace"
+                    "kube-system"
+                    "--helper-image"
+                    "${helperImage.imageName}:${helperImage.imageTag}"
+                  ];
+                  image = with cfg.image; "${imageName}:${imageTag}";
+                  imagePullPolicy = "Never";
+                  name = "local-path-provisioner";
+                  resources = {
+                    limits = {
+                      memory = "50Mi";
+                    };
+                    requests = {
+                      cpu = "100m";
+                      memory = "50Mi";
+                    };
+                  };
+                  volumeMounts = [
+                    {
+                      mountPath = "/etc/config";
+                      name = "config-volume";
+                      readOnly = true;
+                    }
+                  ];
+                }
+              ];
+              serviceAccountName = "local-path-provisioner";
+              tolerations = [
+                {
+                  effect = "NoSchedule";
+                  key = "node-role.kubernetes.io/master";
+                }
+                {
+                  key = "CriticalAddonsOnly";
+                  operator = "Exists";
+                }
+              ];
+              volumes = [
+                {
+                  configMap = {
+                    name = "local-path-provisioner";
+                  };
+                  name = "config-volume";
+                }
+              ];
+            };
+          };
+        };
+      };
+    };
+  };
+}
