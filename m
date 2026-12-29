From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 14:20:12 +0000
Message-ID: <608946.patch.ef1377255f8f@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946/commits/ef1377255f8f6c83cbdf4abe5b5160afca5d7f77
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142012.8cZ51aL6k_pi9rEDo_xfZNCVt6j8B_r_Vnvz11TsVHk@z>

---
 .../services/cluster/rancher/default.nix      | 17 ++++++++++-
 nixos/tests/rancher/auto-deploy.nix           | 29 +++++++++++++++++++
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index b000df971563..deea2d113859 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -30,7 +30,22 @@ let
       containerdConfigTemplateV3File = "/var/lib/rancher/${name}/agent/etc/containerd/config-v3.toml.tmpl";
       staticContentChartDir = "/var/lib/rancher/${name}/server/static/charts";
 
-      manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml_1_2 { };
+      manifestFormat =
+        if jsonManifests then
+          pkgs.formats.json { }
+        else
+          let
+            format = pkgs.formats.yaml_1_1 { };
+          in
+          format
+          // {
+            generate =
+              name: value:
+              pkgs.runCommand name { } ''
+                # K3s cannot parse the YAML 1.1 version directive.
+                sed '1{/^%YAML 1\.1$/d;}' ${format.generate name value} > "$out"
+              '';
+          };
       # Manifests need a valid suffix to be respected
       mkManifestTarget =
         name:
diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
index 437c120f8aed..18b089bb0e7f 100644
--- a/nixos/tests/rancher/auto-deploy.nix
+++ b/nixos/tests/rancher/auto-deploy.nix
@@ -13,6 +13,12 @@
   ...
 }:
 let
+  manifestData = {
+    off = "off";
+    yes = "yes";
+    zero = "0123";
+    duration = "1:20";
+  };
   testImageEnv = pkgs.buildEnv {
     name = "${rancherDistro}-test-image-env";
     paths = with pkgs; [
@@ -149,6 +155,13 @@ in
             };
           };
 
+          manifest-types.content = {
+            apiVersion = "v1";
+            kind = "ConfigMap";
+            metadata.name = "manifest-types";
+            data = manifestData;
+          };
+
           manifest-hello.content = {
             apiVersion = "batch/v1";
             kind = "Job";
@@ -199,6 +212,15 @@ in
                 kind = "Namespace";
                 metadata.name = "test";
               }
+              {
+                apiVersion = "v1";
+                kind = "ConfigMap";
+                metadata = {
+                  name = "extra-types";
+                  namespace = "test";
+                };
+                data = manifestData;
+              }
               # extraDeploy item from a YAML file
               (builtins.toFile "${rancherDistro}-test-chart-extra.yaml" ''
                 apiVersion: v1
@@ -231,6 +253,7 @@ in
   testScript = # python
     ''
       import json
+      from datetime import timedelta
 
       machine.wait_for_unit("${serviceName}")
 
@@ -259,12 +282,18 @@ in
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
