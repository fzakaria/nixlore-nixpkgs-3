From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 11 Jul 2018 22:01:04 +0000
Message-ID: <42748.c404324534@nixpkgs.nixlore.dev>
In-Reply-To: <42748@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#issuecomment-404324534
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah got it, I actually didn't know this either before just now. The reason there's so much trouble with this is because it's hard to get the actual option types out of the submodule. A solution is to use an `internal` option within the submodule to export the info one needs:
```diff
diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index 489410dd15a..4cd707e08cd 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -5,6 +5,8 @@ with lib;
 let
   cfg = config.services.neo4j;
 
+  certDirOpt = options.services.neo4j.directories.certificates;
+
   sslPolicies = mapAttrsToList (
     name: conf: ''
       dbms.ssl.policy.${name}.allow_key_generation=${boolToString conf.allowKeyGeneration}
@@ -392,7 +394,7 @@ in {
     };
 
     ssl.policies = mkOption {
-      type = with types; attrsOf (submodule ({ name, config, ... }: {
+      type = with types; attrsOf (submodule ({ name, config, options, ... }: {
         options = {
 
           allowKeyGeneration = mkOption {
@@ -531,7 +533,27 @@ in {
             '';
           };
 
+          directoriesToCreate = mkOption {
+            type = types.listOf types.path;
+            internal = true;
+            readOnly = true;
+            description = ''
+              Directories of this policy that will be created automatically.
+              This includes all options of type path that are left at the
+              default value.
+            '';
+          };
+
         };
+
+        config.directoriesToCreate = let
+            needsDir = opt: isOption opt && opt.type == types.path && opt.highestPrio >= 1500;
+          in optionals (certDirOpt.highestPrio >= 1500 && options.baseDirectory.highestPrio >= 1500) (map (opt: opt.value) (filter needsDir (attrValues options)));
+
+        # Alternatively:
+        # map (opt: opt.value) (filter (opt: opt.highestPrio >= 1500)
+        #  [ options.baseDirectory options.revokedDir options.trustedDir ]
+
       }));
       default = {};
       description = ''
@@ -564,32 +586,14 @@ in {
   config =
     let
       # Assertion helpers
-      policyNameList = (attrNames cfg.ssl.policies);
-      validPolicyNameList = ["legacy"] ++ policyNameList;
+      policyNameList = attrNames cfg.ssl.policies;
+      validPolicyNameList = [ "legacy" ] ++ policyNameList;
       validPolicyNameString = concatStringsSep ", " validPolicyNameList;
 
       # A list of directories options left at their default.
-      defaultDirectoriesOptionList = builtins.filter (dir: isOption dir && dir.highestPrio >= 1500) (builtins.attrValues options.services.neo4j.directories);
-
-      # Whether directories.certificates was left at its default.
-      certDirIsDefault = options.services.neo4j.directories.certificates.highestPrio >= 1500;
-
-      # The attr set of configured policies and their options, NOT including option defaults.
-      policyDefinitions = builtins.head (options.services.neo4j.ssl.policies.definitions);
-
-      # Policies that retain a default baseDirectory.
-      policiesWithDefaultBase = filterAttrs (n: v: !hasAttrByPath [n "baseDirectory"] policyDefinitions) cfg.ssl.policies;
-
-      policyDirectoriesToCreate =
-        # Only add policy directories when certificates directory is left at its default.
-        if certDirIsDefault then
-          # Add policy baseDirectories left at their default
-          (mapAttrsToList (n: v: v.baseDirectory) policiesWithDefaultBase)
-          # Add policy revokedDir left at their default
-          ++ (mapAttrsToList (n: v: v.revokedDir) (filterAttrs (n: v: !hasAttrByPath [n "revokedDir"] policyDefinitions) policiesWithDefaultBase))
-          # Add policy trustedDir left at their default
-          ++ (mapAttrsToList (n: v: v.trustedDir) (filterAttrs (n: v: !hasAttrByPath [n "trustedDir"] policyDefinitions) policiesWithDefaultBase))
-        else [];
+      defaultDirectoriesOptionList = filter (dir: isOption dir && dir.highestPrio >= 1500) (attrValues options.services.neo4j.directories);
+
+      policyDirectoriesToCreate = concatMap (pol: pol.directoriesToCreate) (attrValues cfg.ssl.policies);
     in
 
     mkIf cfg.enable {
@@ -597,9 +601,9 @@ in {
         { assertion = !elem "legacy" policyNameList;
           message = "The policy 'legacy' is special to Neo4j, and its name is reserved."; }
         { assertion = elem cfg.bolt.sslPolicy validPolicyNameList;
-          message = "Invalid policy assigned: `services.neo4j.bolt.sslPolicy = ${cfg.bolt.sslPolicy}`, defined policies are: ${validPolicyNameString}"; }
+          message = "Invalid policy assigned: `services.neo4j.bolt.sslPolicy = \"${cfg.bolt.sslPolicy}\"`, defined policies are: ${validPolicyNameString}"; }
         { assertion = elem cfg.https.sslPolicy validPolicyNameList;
-          message = "Invalid policy assigned: `services.neo4j.https.sslPolicy = ${cfg.https.sslPolicy}`, defined policies are: ${validPolicyNameString}"; }
+          message = "Invalid policy assigned: `services.neo4j.https.sslPolicy = \"${cfg.https.sslPolicy}\"`, defined policies are: ${validPolicyNameString}"; }
       ];
 
       systemd.services.neo4j = {
```

`internal = true` means that it won't show up in the man page, and `readOnly = true` means you can only assign it once, and that is being done in the config section -> you can't assign it at all in your configuration.nix, aka it's read only.
