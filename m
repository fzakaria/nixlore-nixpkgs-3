From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] buildkite-agent(s): test and properly rename in submodule
Date: Thu, 21 Feb 2019 16:07:13 +0000
Message-ID: <56157.patch.422c5b8c7c00@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/422c5b8c7c00f2a95fe96236cd9473102b924547
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix                      |  3 --
 .../buildkite-agent.nix                       | 41 +++----------------
 .../buildkite-agents.nix                      | 34 +++++++++++----
 3 files changed, 31 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 9cfd9b00ee5b..dc0a175d5bb8 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -286,9 +286,6 @@ with lib;
     (mkRenamedOptionModule [ "hardware" "ckb" "enable" ] [ "hardware" "ckb-next" "enable" ])
     (mkRenamedOptionModule [ "hardware" "ckb" "package" ] [ "hardware" "ckb-next" "package" ])
 
-    # Buildkite Agent
-    (mkRenamedOptionModule [ "services" "buildkite-agent" "meta-data"] [ "services" "buildkite-agent" "tags" ])
-
   ] ++ (flip map [ "blackboxExporter" "collectdExporter" "fritzboxExporter"
                    "jsonExporter" "minioExporter" "nginxExporter" "nodeExporter"
                    "snmpExporter" "unifiExporter" "varnishExporter" ]
diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 1f351220d4ff..f438a4e4fa1a 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -1,52 +1,23 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, options, ... }:
 
 with lib;
 
 let
   cfg = config.services.buildkite-agent;
-
-  mkHookOption = { name, description, example ? null }: {
-    inherit name;
-    value = mkOption {
-      default = null;
-      inherit description;
-      type = types.nullOr types.lines;
-    } // (if example == null then {} else { inherit example; });
-  };
-  mkHookOptions = hooks: listToAttrs (map mkHookOption hooks);
-
-  hooksDir = let
-    mkHookEntry = name: value: ''
-      cat > $out/${name} <<'EOF'
-      #! ${pkgs.runtimeShell}
-      set -e
-      ${value}
-      EOF
-      chmod 755 $out/${name}
-    '';
-  in pkgs.runCommand "buildkite-agent-hooks" {} ''
-    mkdir $out
-    ${concatStringsSep "\n" (mapAttrsToList mkHookEntry (filterAttrs (n: v: v != null) cfg.hooks))}
-  '';
-
 in
 
 {
   options = {
     services.buildkite-agent = mkOption {
       description = ''
-        Options passed to buildkite-agents.
+        Moved to services.buildkite-agents.
       '';
-      default = {};
+      default = { };
     };
   };
 
-  config = mkIf (config.services.buildkite-agent.enable or false) {
-    services.buildkite-agents."" = cfg;
+  config = mkIf (cfg.enable or false) {
+    services.buildkite-agents."" = (lib.mkAliasDefinitions (options.services.buildkite-agent));
+    warnings = [ "services.buildkite-agent has been moved to an attribute set at services.buildkite-agents" ];
   };
-  imports = [
-    (mkRenamedOptionModule [ "services" "buildkite-agent" "token" ]                [ "services" "buildkite-agent" "tokenPath" ])
-    (mkRenamedOptionModule [ "services" "buildkite-agent" "openssh" "privateKey" ] [ "services" "buildkite-agent" "openssh" "privateKeyPath" ])
-    (mkRenamedOptionModule [ "services" "buildkite-agent" "openssh" "privateKeyPath" ] [ "services" "buildkite-agent" "sshKeyPath" ])
-  ];
 }
diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 0823cf1615a8..7fdc0e2421f1 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -33,7 +33,13 @@ let
   let
     fullName = if name == "" then "buildkite-agent" else "buildkite-agent-${name}";
   in
-  {
+  { options = {
+      enable = mkOption {
+        default = true;
+        type = types.bool;
+        description = "Whether to enable this buildkite agent";
+      };
+
       package = mkOption {
         default = pkgs.buildkite-agent;
         defaultText = "pkgs.buildkite-agent";
@@ -49,7 +55,7 @@ let
 
       fullName = mkOption {
         readOnly = true;
-        value = fullName;
+        default = fullName;
         description = "Unit name of buildkite agent";
       };
 
@@ -104,7 +110,7 @@ let
       extraSetup = mkOption {
         type = types.lines;
         default = "";
-        example = "touch /var/lib/buildkite-agent/test";
+        example = "touch $HOME/test";
         description = ''
           Extra commands to execute (as root) while setting up the buildkite dir and config.
           The directory ownership will be fixed up afterwards.
@@ -197,17 +203,27 @@ let
           Command that buildkite-agent 3 will execute when it spawns a shell.
         '';
       };
-    };
+      warnings = mkOption { default = []; };
+};
+  imports = [
+    (mkRenamedOptionModule [ "token" ] [ "tokenPath" ])
+    (mkRenamedOptionModule [ "openssh" "privateKey" ] [ "sshKeyPath" ])
+    (mkRenamedOptionModule [ "openssh" "privateKeyPath" ] [ "sshKeyPath" ])
+    (mkRenamedOptionModule [ "meta-data"] [ "tags" ])
+  ];
+};
 
-  mapAgents = function: lib.mkMerge (lib.mapAttrsToList function cfg);
+  enabledAgents = lib.filterAttrs (n: v: v.enable) cfg;
+  mapAgents = function: lib.mkMerge (lib.mapAttrsToList function enabledAgents);
 in {
   options.services.buildkite-agents = mkOption {
     type = types.attrsOf (types.submodule buildkiteOptions);
     default = {};
-    discription = ''
+    description = ''
       Attribute set of extra agents.
     '';
   };
+  config.warnings = mapAgents (name: cfg: cfg.warnings);
 
   config.users.users = mapAgents (name: cfg: {
     "${cfg.fullName}" =
@@ -219,7 +235,7 @@ in {
       };
     });
 
-  systemd.services = mapAgents (name: cfg: {
+  config.systemd.services = mapAgents (name: cfg: {
     "${cfg.fullName}" =
       { description = "Buildkite Agent";
         wantedBy = [ "multi-user.target" ];
@@ -259,7 +275,7 @@ in {
           '';
 
         serviceConfig =
-          { ExecStart = "${cfg.package}/bin/buildkite-agent start --config /var/lib/buildkite-agent/buildkite-agent.cfg";
+          { ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
             User = "buildkite-agent";
             RestartSec = 5;
             Restart = "on-failure";
@@ -272,7 +288,7 @@ in {
           };
       };
   });
-  assertions = mapAgents (name: cfg: [
+  config.assertions = mapAgents (name: cfg: [
       { assertion = cfg.hooksPath == hooksDir cfg || all isNull (attrValues cfg.hooks);
         message = ''
           Options `services.buildkite-agent.hooksPath' and
