From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rancher: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 14:20:12 +0000
Message-ID: <608946.patch.e0010799c3a8@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946/commits/e0010799c3a8730c943820a34fe0e14430f73cd8
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/rancher/default.nix        | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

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
