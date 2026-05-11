From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] buildenv: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:52 +0000
Message-ID: <519141.patch.876bb03dfd95@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/876bb03dfd950f422e7fbd07bdd9d1fcc9c898ed
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 285 ++++++++++++------------
 1 file changed, 145 insertions(+), 140 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 797126aa7644..07054aa86e42 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -10,151 +10,156 @@
 }:
 
 let
+  inherit (lib)
+    concatMap
+    makeOverridable
+    extendMkDerivation
+    optionalString
+    ;
+  inherit (lib.meta) defaultPriority;
+
   builder = replaceVars ./builder.pl {
     inherit (builtins) storeDir;
   };
-  inherit (lib) concatMap;
 in
 
 # Backward compatibility for deprecated custom overrider <env-pkg>.override
 # TODO(@ShamrockLee): Warn, throw and remove after tree-wide transition.
-lib.makeOverridable (
-  lib.extendMkDerivation {
-    constructDrv = stdenvNoCC.mkDerivation;
-    excludeDrvArgNames = [
-      # Override these arguments directly
-      "derivationArgs"
-
-      # `meta.outputsToInstall` and `extraOutputsToInstall` does not necessarily include the first
-      # element of outputs, while the outPath of the latter will be the string-interpolated result.
-      # Exclude to prevent unexpected context.
-      "paths"
-    ];
-
-    extendDrvArgs =
-      finalAttrs:
-      {
-        # The manifest file (if any).  A symlink $out/manifest will be
-        # created to it.
-        manifest ? "",
-
-        # The paths to symlink.
-        paths,
-
-        # Whether to ignore collisions or abort.
-        ignoreCollisions ? false,
-
-        # Whether to ignore outputs that are a single file instead of a directory.
-        ignoreSingleFileOutputs ? false,
-
-        # Whether to include closures of all input paths.
-        includeClosures ? false,
-
-        # If there is a collision, check whether the contents and permissions match
-        # and only if not, throw a collision error.
-        checkCollisionContents ? true,
-
-        # The paths (relative to each element of `paths') that we want to
-        # symlink (e.g., ["/bin"]).  Any file not inside any of the
-        # directories in the list is not symlinked.
-        pathsToLink ? [ "/" ],
-
-        # The package outputs to include. By default, only the default
-        # output is included.
-        extraOutputsToInstall ? [ ],
-
-        # Root the result in directory "$out${extraPrefix}", e.g. "/share".
-        extraPrefix ? "",
-
-        # Shell commands to run after building the symlink tree.
-        postBuild ? "",
-
-        passthru ? { },
-        meta ? { },
-
-        # Additional stdenv.mkDerivation arguments
-        # such as nativeBuildInputs/buildInputs for postBuild dependencies.
-        derivationArgs ? { },
-
-        # Placeholder name arguments.
-        name ? null,
-        pname ? null,
-        version ? null,
-
-        # `stdenv.mkDerivation` args before introducing derivationArgs.
-        nativeBuildInputs ? null,
-        buildInputs ? null,
-      }@args:
-      let
-        compatArgs = {
-          ${if args ? nativeBuildInputs then "nativeBuildInputs" else null} = nativeBuildInputs;
-          ${if args ? buildInputs then "buildInputs" else null} = buildInputs;
-        };
-      in
-      compatArgs
-      // derivationArgs
-      // {
-        # Explicitly opt in: builder.pl reads all configuration from file $ENV["NIX_ATTRS_JSON_FILE"].
-        __structuredAttrs = true;
-
-        inherit
-          extraOutputsToInstall
-          manifest
-          ignoreCollisions
-          checkCollisionContents
-          ignoreSingleFileOutputs
-          includeClosures
-          meta
-          pathsToLink
-          extraPrefix
-          postBuild
-          ;
-
-        chosenOutputs = map (drv: {
-          paths =
-            # First add the usual output(s): respect if user has chosen explicitly,
-            # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
-            # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
-            # aren't expected to have multiple outputs.
-            (
-              if
-                (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
-              then
-                map (outName: drv.${outName}) drv.meta.outputsToInstall
-              else
-                [ drv ]
-            )
-            # Add any extra outputs specified by the caller of `buildEnv`.
-            ++ concatMap (
-              outName: if drv ? ${outName} then [ drv.${outName} ] else [ ]
-            ) finalAttrs.extraOutputsToInstall;
-          priority = drv.meta.priority or lib.meta.defaultPriority;
-          # Silently use the original `paths` if `passthru.paths` is missing.
-        }) finalAttrs.passthru.paths or paths;
-
-        extraPathsFrom = lib.optionalString finalAttrs.includeClosures (
-          # filter all null elements and concatenate the output paths together
-          # in the final closure
-          writeClosure (lib.concatMap (p: if p == null then [ ] else p.paths) finalAttrs.chosenOutputs)
-        );
-
-        preferLocalBuild = derivationArgs.preferLocalBuild or true;
-        allowSubstitutes = derivationArgs.allowSubstitutes or false;
-
-        buildCommand = ''
-          ${buildPackages.perl}/bin/perl -w ${builder}
-          eval "$postBuild"
-        '';
-
-        passthru = {
-          # The `paths` attribute is referenced and overridden from passthru
-          inherit paths;
-        }
-        // derivationArgs.passthru or { }
-        // passthru;
+makeOverridable (extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+  excludeDrvArgNames = [
+    # Override these arguments directly
+    "derivationArgs"
+
+    # `meta.outputsToInstall` and `extraOutputsToInstall` does not necessarily include the first
+    # element of outputs, while the outPath of the latter will be the string-interpolated result.
+    # Exclude to prevent unexpected context.
+    "paths"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      # The manifest file (if any).  A symlink $out/manifest will be
+      # created to it.
+      manifest ? "",
+
+      # The paths to symlink.
+      paths,
+
+      # Whether to ignore collisions or abort.
+      ignoreCollisions ? false,
+
+      # Whether to ignore outputs that are a single file instead of a directory.
+      ignoreSingleFileOutputs ? false,
+
+      # Whether to include closures of all input paths.
+      includeClosures ? false,
+
+      # If there is a collision, check whether the contents and permissions match
+      # and only if not, throw a collision error.
+      checkCollisionContents ? true,
+
+      # The paths (relative to each element of `paths') that we want to
+      # symlink (e.g., ["/bin"]).  Any file not inside any of the
+      # directories in the list is not symlinked.
+      pathsToLink ? [ "/" ],
+
+      # The package outputs to include. By default, only the default
+      # output is included.
+      extraOutputsToInstall ? [ ],
+
+      # Root the result in directory "$out${extraPrefix}", e.g. "/share".
+      extraPrefix ? "",
+
+      # Shell commands to run after building the symlink tree.
+      postBuild ? "",
+
+      passthru ? { },
+      meta ? { },
+
+      # Additional stdenv.mkDerivation arguments
+      # such as nativeBuildInputs/buildInputs for postBuild dependencies.
+      derivationArgs ? { },
+
+      # Placeholder name arguments.
+      name ? null,
+      pname ? null,
+      version ? null,
+
+      # `stdenv.mkDerivation` args before introducing derivationArgs.
+      nativeBuildInputs ? null,
+      buildInputs ? null,
+    }@args:
+    let
+      compatArgs = {
+        ${if args ? nativeBuildInputs then "nativeBuildInputs" else null} = nativeBuildInputs;
+        ${if args ? buildInputs then "buildInputs" else null} = buildInputs;
       };
-
-    # Function argument set pattern doesn't have an ellipsis
-    inheritFunctionArgs = false;
-  }
-)
+    in
+    compatArgs
+    // derivationArgs
+    // {
+      # Explicitly opt in: builder.pl reads all configuration from file $ENV["NIX_ATTRS_JSON_FILE"].
+      __structuredAttrs = true;
+
+      inherit
+        extraOutputsToInstall
+        manifest
+        ignoreCollisions
+        checkCollisionContents
+        ignoreSingleFileOutputs
+        includeClosures
+        meta
+        pathsToLink
+        extraPrefix
+        postBuild
+        ;
+
+      chosenOutputs = map (drv: {
+        paths =
+          # First add the usual output(s): respect if user has chosen explicitly,
+          # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
+          # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
+          # aren't expected to have multiple outputs.
+          (
+            if
+              (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
+            then
+              map (outName: drv.${outName}) drv.meta.outputsToInstall
+            else
+              [ drv ]
+          )
+          # Add any extra outputs specified by the caller of `buildEnv`.
+          ++ concatMap (
+            outName: if drv ? ${outName} then [ drv.${outName} ] else [ ]
+          ) finalAttrs.extraOutputsToInstall;
+        priority = drv.meta.priority or defaultPriority;
+        # Silently use the original `paths` if `passthru.paths` is missing.
+      }) finalAttrs.passthru.paths or paths;
+
+      extraPathsFrom = optionalString finalAttrs.includeClosures (
+        # filter all null elements and concatenate the output paths together
+        # in the final closure
+        writeClosure (concatMap (p: if p == null then [ ] else p.paths) finalAttrs.chosenOutputs)
+      );
+
+      preferLocalBuild = derivationArgs.preferLocalBuild or true;
+      allowSubstitutes = derivationArgs.allowSubstitutes or false;
+
+      buildCommand = ''
+        ${buildPackages.perl}/bin/perl -w ${builder}
+        eval "$postBuild"
+      '';
+
+      passthru = {
+        # The `paths` attribute is referenced and overridden from passthru
+        inherit paths;
+      }
+      // derivationArgs.passthru or { }
+      // passthru;
+    };
+
+  # Function argument set pattern doesn't have an ellipsis
+  inheritFunctionArgs = false;
+})
