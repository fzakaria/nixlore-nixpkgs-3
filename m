From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/36] environment.etc change type: datadog-agent.nix
Date: Sun, 25 Aug 2019 18:40:51 +0000
Message-ID: <67458.patch.77ac10c61f9c@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/77ac10c61f9cc69e107a77b2aef1ec63ccebd9c6
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/datadog-agent.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index 7f78db74677c..a3b9a34bfc01 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -22,10 +22,10 @@ let
   # Generate Datadog configuration files for each configured checks.
   # This works because check configurations have predictable paths,
   # and because JSON is a valid subset of YAML.
-  makeCheckConfigs = entries: mapAttrsToList (name: conf: {
-    source = pkgs.writeText "${name}-check-conf.yaml" (builtins.toJSON conf);
-    target = "datadog-agent/conf.d/${name}.d/conf.yaml";
-  }) entries;
+  makeCheckConfigs = entries: mapAttrs' (name: conf: nameValuePair
+  "datadog-agent/conf.d/${name}.d/conf.yaml"
+  {source = pkgs.writeText "${name}-check-conf.yaml" (builtins.toJSON conf);})
+  entries;
 
   defaultChecks = {
     disk = cfg.diskCheck;
@@ -34,10 +34,9 @@ let
 
   # Assemble all check configurations and the top-level agent
   # configuration.
-  etcfiles = with pkgs; with builtins; [{
-    source = writeText "datadog.yaml" (toJSON ddConf);
-    target = "datadog-agent/datadog.yaml";
-  }] ++ makeCheckConfigs (cfg.checks // defaultChecks);
+  etcfiles = with pkgs; with builtins; {
+    "datadog-agent/datadog.yaml".source = writeText "datadog.yaml" (toJSON ddConf);
+  } // (makeCheckConfigs (cfg.checks // defaultChecks));
 
   # Apply the configured extraIntegrations to the provided agent
   # package. See the documentation of `dd-agent/integrations-core.nix`
