From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] buildkite-agents: Improve documentation
Date: Fri, 12 Apr 2019 15:21:04 +0000
Message-ID: <59358.patch.6de05948585b@nixpkgs.nixlore.dev>
In-Reply-To: <59358@nixpkgs.nixlore.dev>
References: <59358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59358/commits/6de05948585b8dae7670ba41989124a6860e6ac1
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix                             |  3 ---
 .../continuous-integration/buildkite-agents.nix      | 12 +++++++++---
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index c4624c9a626c..4ae642222740 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -257,9 +257,6 @@ with lib;
     (mkRenamedOptionModule [ "networking" "extraResolvconfConf" ] [ "networking" "resolvconf" "extraConfig" ])
     (mkRenamedOptionModule [ "networking" "resolvconfOptions" ] [ "networking" "resolvconf" "extraOptions" ])
 
-    # Buildkite Agent
-    (mkRenamedOptionModule [ "services" "buildkite-agent" "meta-data"] [ "services" "buildkite-agent" "tags" ])
-
   ] ++ (flip map [ "blackboxExporter" "collectdExporter" "fritzboxExporter"
                    "jsonExporter" "minioExporter" "nginxExporter" "nodeExporter"
                    "snmpExporter" "unifiExporter" "varnishExporter" ]
diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index d909eb8cb120..36a2f30e28f5 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -56,7 +56,9 @@ let
       fullName = mkOption {
         readOnly = true;
         default = fullName;
-        description = "Unit name of buildkite agent";
+        description = ''
+          Full name of the systemd service unit and of the user it runs as.
+        '';
       };
 
       runtimePackages = mkOption {
@@ -80,7 +82,7 @@ let
         type = types.str;
         default = "%hostname-${name}-%n";
         description = ''
-          The name of the agent.
+          The name of the agent as seen in the buildkite dashboard.
         '';
       };
 
@@ -213,7 +215,11 @@ in {
     type = types.attrsOf (types.submodule buildkiteOptions);
     default = {};
     description = ''
-      Attribute set of extra agents.
+      Attribute set of buildkite agents.
+
+      The attribute key is combined with the hostname and a unique integer to
+      create the final agent name. This can be overridden by setting the `name`
+      attribute.
     '';
   };
 
