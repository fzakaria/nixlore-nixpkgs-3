From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/buildkite-agents: move mkRemovedOptionModule for old module to imports
Date: Mon, 09 Sep 2019 20:31:34 +0000
Message-ID: <68378.patch.8d69a9d425f6@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/8d69a9d425f69fdc41ac0c3b2a918d39e46688ad
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix                                    | 3 ---
 .../services/continuous-integration/buildkite-agents.nix    | 6 +++++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 701f7c8faab9..d1303f90ad8d 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -273,9 +273,6 @@ with lib;
     (mkRenamedOptionModule [ "networking" "extraResolvconfConf" ] [ "networking" "resolvconf" "extraConfig" ])
     (mkRenamedOptionModule [ "networking" "resolvconfOptions" ] [ "networking" "resolvconf" "extraOptions" ])
 
-    # Buildkite Agent
-    (mkRemovedOptionModule [ "services" "buildkite-agent"] "services.buildkite-agent has been moved to an attribute set at services.buildkite-agents")
-
     # Redshift
     (mkChangedOptionModule [ "services" "redshift" "latitude" ] [ "location" "latitude" ]
       (config:
diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 50e68f430e7a..168e025d1e45 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -29,7 +29,7 @@ let
     ${concatStringsSep "\n" (mapAttrsToList mkHookEntry (filterAttrs (n: v: v != null) cfg.hooks))}
   '';
 
-  buildkiteOptions =  { name ? "", config, ... }:
+  buildkiteOptions = { name ? "", config, ... }:
   { options = {
       enable = mkOption {
         default = true;
@@ -208,6 +208,10 @@ let
   enabledAgents = lib.filterAttrs (n: v: v.enable) cfg;
   mapAgents = function: lib.mkMerge (lib.mapAttrsToList function enabledAgents);
 in {
+  imports = [
+    (mkRemovedOptionModule [ "services" "buildkite-agent"] "services.buildkite-agent has been moved to an attribute set at services.buildkite-agents")
+  ];
+
   options.services.buildkite-agents = mkOption {
     type = types.attrsOf (types.submodule buildkiteOptions);
     default = {};
