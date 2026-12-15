From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/dotnet: get rid of all uses of `rec`
Date: Tue, 15 Dec 2026 15:13:02 +0000
Message-ID: <602808.patch.a0aff2bbfcc9@nixpkgs.nixlore.dev>
In-Reply-To: <602808@nixpkgs.nixlore.dev>
References: <602808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602808/commits/a0aff2bbfcc9dfc2bc052b93f4bd8e9bd0c6efe9
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215151302.myX8z8k_3tQMEmTZVWrm4gayr4Ez3caz5MMFT-SBFpY@z>

---
 .../dotnet/add-nuget-deps/default.nix         | 118 +++++++++---------
 .../dotnet/build-dotnet-module/default.nix    |  14 ++-
 .../dotnet/fetch-nupkg/default.nix            |   2 +-
 3 files changed, 69 insertions(+), 65 deletions(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 468c8c4565c7..dd3960417000 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -63,72 +63,74 @@ attrs
     // {
       nugetDeps = deps;
     }
-    // lib.optionalAttrs (nugetDeps == null || lib.isPath nugetDeps) rec {
-      fetch-drv =
-        let
-          pkg' = finalPackage.overrideAttrs (old: {
-            buildInputs = attrs.buildInputs or [ ];
-            nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ cacert ];
-            keepNugetConfig = true;
-            dontBuild = true;
-            doCheck = false;
-            dontInstall = true;
-            doInstallCheck = false;
-            dontFixup = true;
-            doDist = false;
-          });
-        in
-        pkg'.overrideAttrs overrideFetchAttrs;
-      fetch-deps =
-        let
-          drv = builtins.unsafeDiscardOutputDependency fetch-drv.drvPath;
-
-          innerScript = replaceVarsWith {
-            src = ./fetch-deps.sh;
-            isExecutable = true;
-            replacements = {
-              binPath = lib.makeBinPath [
-                nixfmt
-                nuget-to-json
-              ];
+    // lib.optionalAttrs (nugetDeps == null || lib.isPath nugetDeps) (
+      lib.fix (self: {
+        fetch-drv =
+          let
+            pkg' = finalPackage.overrideAttrs (old: {
+              buildInputs = attrs.buildInputs or [ ];
+              nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ cacert ];
+              keepNugetConfig = true;
+              dontBuild = true;
+              doCheck = false;
+              dontInstall = true;
+              doInstallCheck = false;
+              dontFixup = true;
+              doDist = false;
+            });
+          in
+          pkg'.overrideAttrs overrideFetchAttrs;
+        fetch-deps =
+          let
+            drv = builtins.unsafeDiscardOutputDependency self.fetch-drv.drvPath;
+
+            innerScript = replaceVarsWith {
+              src = ./fetch-deps.sh;
+              isExecutable = true;
+              replacements = {
+                binPath = lib.makeBinPath [
+                  nixfmt
+                  nuget-to-json
+                ];
+              };
             };
-          };
 
-          defaultDepsFile =
-            # Wire in the depsFile such that running the script with no args
-            # runs it against the correct deps file by default.
-            # Note that toString is necessary here as it results in the path at
-            # eval time (i.e. to the file in your local Nixpkgs checkout) rather
-            # than the Nix store path of the path after it's been imported.
-            if lib.isPath nugetDeps && !lib.isStorePath nugetDeps then
-              toString nugetDeps
-            else
-              ''$(mktemp -t "${finalAttrs.pname or finalPackage.name}-deps-XXXXXX.nix")'';
+            defaultDepsFile =
+              # Wire in the depsFile such that running the script with no args
+              # runs it against the correct deps file by default.
+              # Note that toString is necessary here as it results in the path at
+              # eval time (i.e. to the file in your local Nixpkgs checkout) rather
+              # than the Nix store path of the path after it's been imported.
+              if lib.isPath nugetDeps && !lib.isStorePath nugetDeps then
+                toString nugetDeps
+              else
+                ''$(mktemp -t "${finalAttrs.pname or finalPackage.name}-deps-XXXXXX.nix")'';
 
-        in
-        writeShellScript "${finalPackage.name}-fetch-deps" ''
-          set -euo pipefail
+          in
+          writeShellScript "${finalPackage.name}-fetch-deps" ''
+            set -euo pipefail
 
-          echo 'fetching dependencies for' ${lib.escapeShellArg finalPackage.name} >&2
+            echo 'fetching dependencies for' ${lib.escapeShellArg finalPackage.name} >&2
 
-          # this needs to be before TMPDIR is changed, so the output isn't deleted
-          # if it uses mktemp
-          ${lib.toShellVars { inherit defaultDepsFile; }}
-          depsFile=$(realpath "''${1:-$defaultDepsFile}")
+            # this needs to be before TMPDIR is changed, so the output isn't deleted
+            # if it uses mktemp
+            ${lib.toShellVars { inherit defaultDepsFile; }}
+            depsFile=$(realpath "''${1:-$defaultDepsFile}")
 
-          export TMPDIR
-          TMPDIR=$(mktemp -d -t fetch-deps-${lib.escapeShellArg finalPackage.name}.XXXXXX)
-          trap 'chmod -R +w "$TMPDIR" && rm -fr "$TMPDIR"' EXIT
+            export TMPDIR
+            TMPDIR=$(mktemp -d -t fetch-deps-${lib.escapeShellArg finalPackage.name}.XXXXXX)
+            trap 'chmod -R +w "$TMPDIR" && rm -fr "$TMPDIR"' EXIT
 
-          export NUGET_HTTP_CACHE_PATH=''${NUGET_HTTP_CACHE_PATH-~/.local/share/NuGet/v3-cache}
+            export NUGET_HTTP_CACHE_PATH=''${NUGET_HTTP_CACHE_PATH-~/.local/share/NuGet/v3-cache}
 
-          HOME=$TMPDIR/home
-          mkdir "$HOME"
+            HOME=$TMPDIR/home
+            mkdir "$HOME"
 
-          cd "$TMPDIR"
+            cd "$TMPDIR"
 
-          NIX_BUILD_SHELL=${lib.escapeShellArg runtimeShell} ${nix}/bin/nix-shell \
-            --pure --keep NUGET_HTTP_CACHE_PATH --run 'source '${lib.escapeShellArg innerScript}' '"''${depsFile@Q}" "${drv}"
-        '';
-    };
+            NIX_BUILD_SHELL=${lib.escapeShellArg runtimeShell} ${nix}/bin/nix-shell \
+              --pure --keep NUGET_HTTP_CACHE_PATH --run 'source '${lib.escapeShellArg innerScript}' '"''${depsFile@Q}" "${drv}"
+          '';
+      })
+    );
 }
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 352140e80311..53d4ee3e7c19 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -230,12 +230,14 @@ stdenvNoCC.mkDerivation (
       inherit nugetDeps;
       overrideFetchAttrs =
         old:
-        lib.optionalAttrs ((args'.runtimeId or null) == null) rec {
-          dotnetRuntimeIds = map (system: dotnetCorePackages.systemToDotnetRid system) meta.platforms;
-          buildInputs =
-            old.buildInputs
-            ++ lib.concatLists (lib.attrValues (lib.getAttrs dotnetRuntimeIds dotnet-sdk.targetPackages));
-        };
+        lib.optionalAttrs ((args'.runtimeId or null) == null) (
+          lib.fix (self: {
+            dotnetRuntimeIds = map (system: dotnetCorePackages.systemToDotnetRid system) meta.platforms;
+            buildInputs =
+              old.buildInputs
+              ++ lib.concatLists (lib.attrValues (lib.getAttrs self.dotnetRuntimeIds dotnet-sdk.targetPackages));
+          })
+        );
     } args'' finalAttrs
   else
     args''
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index f0e53ccc751e..e7fceeea082f 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -20,7 +20,7 @@ lib.makeOverridable (
     installable ? false,
   }:
   let
-    package = stdenvNoCC.mkDerivation rec {
+    package = stdenvNoCC.mkDerivation {
       inherit pname version;
 
       src = fetchurl {
