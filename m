From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] check-meta.nix: move options to `config.nix`
Date: Sat, 09 Mar 2019 14:42:02 +0000
Message-ID: <57123.patch.4e990245dab8@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123/commits/4e990245dab83693eaf1e38cb5da6d40f92bb311
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also makes "Unfree" and "Insecure" options homogenous.
---
 pkgs/stdenv/generic/check-meta.nix | 127 ++++++++++++-----------------
 pkgs/top-level/config.nix          |  76 +++++++++++++++++
 2 files changed, 128 insertions(+), 75 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index fe0c8cfad919..f23ea2af16e0 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -4,20 +4,6 @@
 { lib, config, hostPlatform, meta }:
 
 let
-  # If we're in hydra, we can dispense with the more verbose error
-  # messages and make problems easier to spot.
-  inHydra = config.inHydra or false;
-
-  # See discussion at https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298385426
-  # for why this defaults to false, but I (@copumpkin) want to default it to true soon.
-  shouldCheckMeta = config.checkMeta or false;
-
-  allowUnfree = config.allowUnfree or false
-    || builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1";
-
-  whitelist = config.whitelistedLicenses or [];
-  blacklist = config.blacklistedLicenses or [];
-
   onlyLicenses = list:
     lib.lists.all (license:
       let l = lib.licenses.${license.shortName or "BROKEN"} or false; in
@@ -26,8 +12,8 @@ let
     ) list;
 
   areLicenseListsValid =
-    if lib.mutuallyExclusive whitelist blacklist then
-      assert onlyLicenses whitelist; assert onlyLicenses blacklist; true
+    if lib.mutuallyExclusive config.whitelistedLicenses config.blacklistedLicenses then
+      assert onlyLicenses config.whitelistedLicenses; assert onlyLicenses config.blacklistedLicenses; true
     else
       throw "whitelistedLicenses and blacklistedLicenses are not mutually exclusive.";
 
@@ -35,99 +21,89 @@ let
     attrs ? meta.license;
 
   hasWhitelistedLicense = assert areLicenseListsValid; attrs:
-    hasLicense attrs && builtins.elem attrs.meta.license whitelist;
+    hasLicense attrs && builtins.elem attrs.meta.license config.whitelistedLicenses;
 
   hasBlacklistedLicense = assert areLicenseListsValid; attrs:
-    hasLicense attrs && builtins.elem attrs.meta.license blacklist;
-
-  allowBroken = config.allowBroken or false
-    || builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";
-
-  allowUnsupportedSystem = config.allowUnsupportedSystem or false
-    || builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
+    hasLicense attrs && builtins.elem attrs.meta.license config.blacklistedLicenses;
 
   isUnfree = licenses: lib.lists.any (l: !l.free or true) licenses;
 
-  # Alow granular checks to allow only some unfree packages
-  # Example:
-  # {pkgs, ...}:
-  # {
-  #   allowUnfree = false;
-  #   allowUnfreePredicate = (x: pkgs.lib.hasPrefix "flashplayer-" x.name);
-  # }
-  allowUnfreePredicate = config.allowUnfreePredicate or (x: false);
-
   # Check whether unfree packages are allowed and if not, whether the
   # package has an unfree license and is not explicitely allowed by the
   # `allowUnfreePredicate` function.
   hasDeniedUnfreeLicense = attrs:
-    !allowUnfree &&
+    !config.allowUnfree &&
     hasLicense attrs &&
     isUnfree (lib.lists.toList attrs.meta.license) &&
-    !allowUnfreePredicate attrs;
-
-  allowInsecureDefaultPredicate = x: builtins.elem x.name (config.permittedInsecurePackages or []);
-  allowInsecurePredicate = x: (config.allowInsecurePredicate or allowInsecureDefaultPredicate) x;
+    !(config.allowUnfreePredicate attrs);
 
   hasAllowedInsecure = attrs:
     (attrs.meta.knownVulnerabilities or []) == [] ||
-    allowInsecurePredicate attrs ||
-    builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
+    config.allowInsecure ||
+    config.allowInsecurePredicate attrs;
 
   showLicense = license: license.shortName or "unknown";
 
   pos_str = meta.position or "«unknown-file»";
 
   remediation = {
-    unfree = remediate_whitelist "Unfree";
-    broken = remediate_whitelist "Broken";
-    unsupported = remediate_whitelist "UnsupportedSystem";
+    broken = remediate_whitelist "Broken" false;
+    unsupported = remediate_whitelist "UnsupportedSystem" false;
     blacklisted = x: "";
+    unfree = remediate_unfree;
     insecure = remediate_insecure;
     broken-outputs = remediateOutputsToInstall;
     unknown-meta = x: "";
   };
-  remediate_whitelist = allow_attr: attrs:
-    ''
+
+  remediate_whitelist = allow_attr: permitted: attrs: let
+    name = attrs.name or "«name-missing»";
+  in ''
       a) For `nixos-rebuild` you can set
-        { nixpkgs.config.allow${allow_attr} = true; }
+    '' + (lib.optionalString permitted ''
+
+         {
+           nixpkgs.config.permitted${allow_attr}Packages = [
+             "${name}"
+           ];
+         }
+      or
+    '') + ''
+         { nixpkgs.config.allow${allow_attr} = true; }
+
       in configuration.nix to override this.
 
+    '' + ''
       b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
+    '' + (lib.optionalString permitted ''
+
+         {
+           permitted${allow_attr}Packages = [
+             "${name}"
+           ];
+         }
+      or
+    '') + ''
         { allow${allow_attr} = true; }
+
       to ~/.config/nixpkgs/config.nix.
     '';
 
-  remediate_insecure = attrs:
+  remediate_unfree = attrs:
     ''
+      This package is unfree, but you can install it anyway by using one of the following methods:
 
-      Known issues:
-    '' + (lib.concatStrings (map (issue: " - ${issue}\n") attrs.meta.knownVulnerabilities)) + ''
-
-        You can install it anyway by whitelisting this package, using the
-        following methods:
-
-        a) for `nixos-rebuild` you can add ‘${attrs.name or "«name-missing»"}’ to
-           `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
-           like so:
+    '' + (remediate_whitelist "Unfree" true attrs);
 
-             {
-               nixpkgs.config.permittedInsecurePackages = [
-                 "${attrs.name or "«name-missing»"}"
-               ];
-             }
+  remediate_insecure = attrs:
+    ''
+      Known issues:
 
-        b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
-        ‘${attrs.name or "«name-missing»"}’ to `permittedInsecurePackages` in
-        ~/.config/nixpkgs/config.nix, like so:
+    '' + (lib.concatStrings (map (issue: " - ${issue}\n") attrs.meta.knownVulnerabilities)) + ''
 
-             {
-               permittedInsecurePackages = [
-                 "${attrs.name or "«name-missing»"}"
-               ];
-             }
+      You can install it anyway by using one of the following methods:
 
-      '';
+    '' + (remediate_whitelist "Insecure" true attrs);
 
   remediateOutputsToInstall = attrs: let
       expectedOutputs = attrs.meta.outputsToInstall or [];
@@ -145,7 +121,7 @@ let
 
   handleEvalIssue = attrs: { reason , errormsg ? "" }:
     let
-      msg = if inHydra
+      msg = if config.inHydra
         then "Failed to evaluate ${attrs.name or "«name-missing»"}: «${reason}»: ${errormsg}"
         else ''
           Package ‘${attrs.name or "«name-missing»"}’ in ${pos_str} ${errormsg}, refusing to evaluate.
@@ -207,7 +183,8 @@ let
     if metaTypes?${k} then
       if metaTypes.${k}.check v then null else "key '${k}' has a value ${toString v} of an invalid type ${builtins.typeOf v}; expected ${metaTypes.${k}.description}"
     else "key '${k}' is unrecognized; expected one of: \n\t      [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames metaTypes)}]";
-  checkMeta = meta: if shouldCheckMeta then lib.remove null (lib.mapAttrsToList checkMetaAttr meta) else [];
+
+  checkMeta = meta: if config.checkMeta then lib.remove null (lib.mapAttrsToList checkMetaAttr meta) else [];
 
   checkPlatform = attrs: let
       anyMatch = lib.any (lib.meta.platformMatch hostPlatform);
@@ -218,7 +195,7 @@ let
       expectedOutputs = attrs.meta.outputsToInstall or [];
       actualOutputs = attrs.outputs or [ "out" ];
       missingOutputs = builtins.filter (output: ! builtins.elem output actualOutputs) expectedOutputs;
-    in if shouldCheckMeta
+    in if config.checkMeta
        then builtins.length missingOutputs > 0
        else false;
 
@@ -233,9 +210,9 @@ let
       { valid = false; reason = "unfree"; errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)"; }
     else if hasBlacklistedLicense attrs then
       { valid = false; reason = "blacklisted"; errormsg = "has a blacklisted license (‘${showLicense attrs.meta.license}’)"; }
-    else if !allowBroken && attrs.meta.broken or false then
+    else if !config.allowBroken && attrs.meta.broken or false then
       { valid = false; reason = "broken"; errormsg = "is marked as broken"; }
-    else if !allowUnsupportedSystem && !(checkPlatform attrs) then
+    else if !config.allowUnsupportedSystem && !(checkPlatform attrs) then
       { valid = false; reason = "unsupported"; errormsg = "is not supported on ‘${hostPlatform.config}’"; }
     else if !(hasAllowedInsecure attrs) then
       { valid = false; reason = "insecure"; errormsg = "is marked as insecure"; }
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 17ded76a0649..6d625130cf0e 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -38,6 +38,82 @@ let
 
     /* Config options */
 
+    inHydra = mkMeta {
+      internal = true;
+      description = ''
+        If we're in hydra, we can dispense with the more verbose error
+        messages and make problems easier to spot.
+      '';
+    };
+
+    allowBroken = mkMeta {
+      default = builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";
+      defaultText = ''builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1"'';
+      feature = "permit evaluation of broken packages";
+    };
+
+    allowUnsupportedSystem = mkMeta {
+      default = builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
+      defaultText = ''builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1"'';
+      feature = "permit evaluation of packages not available for the current system";
+    };
+
+    allowUnfree = mkMeta {
+      default = builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1";
+      defaultText = ''builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1"'';
+      feature = "permit evaluation of unfree packages";
+    };
+
+    permittedUnfreePackages = mkMeta {
+      type = types.listOf types.str;
+      default = [];
+      description = "A list of permitted unfree packages.";
+    };
+
+    allowUnfreePredicate = mkMeta {
+      type = types.unspecified;
+      default = x: builtins.elem x.name config.permittedUnfreePackages;
+      description = "A predicate permitting evaluation for some unfree packages.";
+    };
+
+    allowInsecure = mkMeta {
+      default = builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
+      defaultText = ''builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1"'';
+      feature = "permit evaluation of packages marked as insecure";
+    };
+
+    permittedInsecurePackages = mkMeta {
+      type = types.listOf types.str;
+      default = [];
+      description = "A list of permitted insecure packages.";
+    };
+
+    allowInsecurePredicate = mkMeta {
+      type = types.unspecified;
+      default = x: builtins.elem x.name config.permittedInsecurePackages;
+      description = "A predicate for permitting evaluation for some insecure packages.";
+    };
+
+    whitelistedLicenses = mkMeta {
+      type = types.listOf types.unspecified;
+      default = [];
+      description = "A list of whitelisted licenses.";
+    };
+
+    blacklistedLicenses = mkMeta {
+      type = types.listOf types.unspecified;
+      default = [];
+      description = "A list of blacklisted licenses.";
+    };
+
+    # TODO: packageOverrides, needs functionTo removed in 4ff1ab5a56f1280d2de319ad4eb4b2796e07ed35
+
+    # See discussion at https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298385426
+    # for why this defaults to false, but I (@copumpkin) want to default it to true soon.
+    checkMeta = mkMeta {
+      feature = "check <literal>meta</literal> attributes of all the packages";
+    };
+
     doCheckByDefault = mkMassRebuild {
       feature = "run <literal>checkPhase</literal> by default";
     };
