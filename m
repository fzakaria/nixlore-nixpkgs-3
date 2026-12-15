From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/dotnet: get rid of all uses of `rec`
Date: Tue, 15 Dec 2026 15:13:02 +0000
Message-ID: <602808.patch.1bae99e0dfda@nixpkgs.nixlore.dev>
In-Reply-To: <602808@nixpkgs.nixlore.dev>
References: <602808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602808/commits/1bae99e0dfdaaea1f6d182e528c66e6f30b9d90e
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/add-nuget-deps/default.nix      | 6 +++---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 6 +++---
 pkgs/build-support/dotnet/fetch-nupkg/default.nix         | 2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 468c8c4565c7..1a68d0c50410 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -63,7 +63,7 @@ attrs
     // {
       nugetDeps = deps;
     }
-    // lib.optionalAttrs (nugetDeps == null || lib.isPath nugetDeps) rec {
+    // lib.optionalAttrs (nugetDeps == null || lib.isPath nugetDeps) (lib.fix (self: {
       fetch-drv =
         let
           pkg' = finalPackage.overrideAttrs (old: {
@@ -81,7 +81,7 @@ attrs
         pkg'.overrideAttrs overrideFetchAttrs;
       fetch-deps =
         let
-          drv = builtins.unsafeDiscardOutputDependency fetch-drv.drvPath;
+          drv = builtins.unsafeDiscardOutputDependency self.fetch-drv.drvPath;
 
           innerScript = replaceVarsWith {
             src = ./fetch-deps.sh;
@@ -130,5 +130,5 @@ attrs
           NIX_BUILD_SHELL=${lib.escapeShellArg runtimeShell} ${nix}/bin/nix-shell \
             --pure --keep NUGET_HTTP_CACHE_PATH --run 'source '${lib.escapeShellArg innerScript}' '"''${depsFile@Q}" "${drv}"
         '';
-    };
+    }));
 }
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 352140e80311..43d97ab14350 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -230,12 +230,12 @@ stdenvNoCC.mkDerivation (
       inherit nugetDeps;
       overrideFetchAttrs =
         old:
-        lib.optionalAttrs ((args'.runtimeId or null) == null) rec {
+        lib.optionalAttrs ((args'.runtimeId or null) == null) (lib.fix (self: {
           dotnetRuntimeIds = map (system: dotnetCorePackages.systemToDotnetRid system) meta.platforms;
           buildInputs =
             old.buildInputs
-            ++ lib.concatLists (lib.attrValues (lib.getAttrs dotnetRuntimeIds dotnet-sdk.targetPackages));
-        };
+            ++ lib.concatLists (lib.attrValues (lib.getAttrs self.dotnetRuntimeIds dotnet-sdk.targetPackages));
+        }));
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
