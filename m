From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] buildkite-agent: change tags to attrset
Date: Thu, 21 Feb 2019 16:07:11 +0000
Message-ID: <56157.patch.b087966bff7a@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/b087966bff7a04b8f53d11dbe81391956bcbe67f
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/buildkite-agent.nix  | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index f56d2af66c4d..523e8577824e 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -75,12 +75,16 @@ in
       };
 
       tags = mkOption {
-        type = types.str;
-        default = "";
-        example = "queue=default,docker=true,ruby2=true";
+        type = let
+          commasToAttrs = commas: builtins.foldl'
+            (prev: cur: let pair = builtins.split "=" cur; in
+                 prev // {"${lib.head pair}" = lib.last pair; })
+            {} (lib.remove [] (builtins.split "," commas)); in
+          types.coercedTo types.string commasToAttrs (types.attrsOf types.str);
+        default = {};
+        example = { queue = "default"; docker = "true"; ruby2 ="true"; };
         description = ''
-          Meta data for the agent. This is a comma-separated list of
-          <code>key=value</code> pairs.
+          Meta data for the agent.
         '';
       };
 
@@ -220,6 +224,7 @@ in
         preStart = let
           sshDir = "${cfg.dataDir}/.ssh";
           sshKeyPath = toString cfg.sshKeyPath;
+          tagStr = lib.concatStringsSep "," (lib.mapAttrsToList (name: value: "${name}=${value}") cfg.tags);
         in
           ''
             ${optionalString (cfg.sshKeyPath != null) ''
@@ -231,7 +236,7 @@ in
             cat > "${cfg.dataDir}/buildkite-agent.cfg" <<EOF
             token="$(cat ${toString cfg.tokenPath})"
             name="${cfg.name}"
-            tags="${cfg.tags}"
+            tags="${tagStr}"
             build-path="${cfg.dataDir}/builds"
             hooks-path="${cfg.hooksPath}"
             ${cfg.extraConfig}
