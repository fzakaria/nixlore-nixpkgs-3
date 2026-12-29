From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/rancher: test manifest string types
Date: Tue, 29 Dec 2026 14:20:13 +0000
Message-ID: <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946/commits/70ca8bf7351cd581f056005d10ad42d03b2183b5
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rancher/auto-deploy.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
index 437c120f8aed..9287215f1117 100644
--- a/nixos/tests/rancher/auto-deploy.nix
+++ b/nixos/tests/rancher/auto-deploy.nix
@@ -13,6 +13,17 @@
   ...
 }:
 let
+  manifestData = {
+    off = "off";
+    yes = "yes";
+    zero = "0123";
+    duration = "1:20";
+  };
+  manifestConfigMap = {
+    apiVersion = "v1";
+    kind = "ConfigMap";
+    data = manifestData;
+  };
   testImageEnv = pkgs.buildEnv {
     name = "${rancherDistro}-test-image-env";
     paths = with pkgs; [
@@ -149,6 +160,10 @@ in
             };
           };
 
+          manifest-types.content = manifestConfigMap // {
+            metadata.name = "manifest-types";
+          };
+
           manifest-hello.content = {
             apiVersion = "batch/v1";
             kind = "Job";
@@ -199,6 +214,15 @@ in
                 kind = "Namespace";
                 metadata.name = "test";
               }
+              (
+                manifestConfigMap
+                // {
+                  metadata = {
+                    name = "extra-types";
+                    namespace = "test";
+                  };
+                }
+              )
               # extraDeploy item from a YAML file
               (builtins.toFile "${rancherDistro}-test-chart-extra.yaml" ''
                 apiVersion: v1
@@ -231,6 +255,7 @@ in
   testScript = # python
     ''
       import json
+      from datetime import timedelta
 
       machine.wait_for_unit("${serviceName}")
 
@@ -259,12 +284,18 @@ in
         machine.wait_until_succeeds("kubectl get ns foo")
         machine.wait_until_succeeds("kubectl wait --for=condition=complete job/manifest-hello")
         machine.fail("kubectl get ns absent")
+        machine.wait_until_succeeds("kubectl get configmap manifest-types", timeout=timedelta(seconds=60))
+        manifest_types = json.loads(machine.succeed("kubectl get configmap manifest-types -o json"))["data"]
+        t.assertEqual(manifest_types, ${builtins.toJSON manifestData})
 
       with subtest("Completion of chart test jobs"):
         machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-hello")
         machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-values-file")
         machine.wait_until_succeeds("kubectl -n test wait --for=condition=complete job/chart-advanced")
         machine.succeed("kubectl -n test get configmap extra-from-file")
+        machine.wait_until_succeeds("kubectl -n test get configmap extra-types", timeout=timedelta(seconds=60))
+        extra_types = json.loads(machine.succeed("kubectl -n test get configmap extra-types -o json"))["data"]
+        t.assertEqual(extra_types, ${builtins.toJSON manifestData})
 
       with subtest("Output of manifest test job"):
         hello_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=manifest-hello")
