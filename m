From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchGoModules: init
Date: Sun, 25 Oct 2026 06:12:35 +0000
Message-ID: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
In-Reply-To: <578640@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640/commits/1f443c7a2d15a9ee2eb46bb603fc83b4d5cb8d87
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split logic out of module.nix without any rebuilds

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/go/fetchGoModules.nix | 156 +++++++++++++++++++++++
 pkgs/build-support/go/module.nix         | 122 ++++--------------
 pkgs/top-level/all-packages.nix          |   3 +
 3 files changed, 184 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/build-support/go/fetchGoModules.nix

diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
new file mode 100644
index 000000000000..d9fc2dbcdf2d
--- /dev/null
+++ b/pkgs/build-support/go/fetchGoModules.nix
@@ -0,0 +1,156 @@
+{
+  go,
+  cacert,
+  gitMinimal,
+  lib,
+  stdenv,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      hash,
+
+      # The go.sum file to track which can cause rebuilds.
+      goSum ? null,
+
+      name ?
+        let
+          prefix =
+            if (finalAttrs.pname or null) != null && (finalAttrs.version or null) != null then
+              "${finalAttrs.pname}-${finalAttrs.version}-"
+            else
+              throw "fetchGoModules requires either a `name`, or both `pname` and `version`";
+
+          # If "goSum" is supplied then it can cause the vendor directory to rebuild.
+          # Attach the hash name of the "go.sum" file so we can rebuild when it changes.
+          suffix = lib.optionalString (
+            goSum != null
+          ) "-${(lib.removeSuffix "-go.sum" (lib.removePrefix "${builtins.storeDir}/" finalAttrs.goSum))}";
+        in
+        "${prefix}go-modules${suffix}",
+
+      # Directory to the `go.mod` and `go.sum` relative to the `src`.
+      modRoot ? "./",
+
+      # Whether to delete the vendor folder supplied with the source.
+      deleteVendor ? false,
+
+      # Whether to fetch (go mod download) and proxy the vendor directory.
+      proxyVendor ? false,
+
+      nativeBuildInputs ? [ ],
+
+      ...
+    }@args:
+    {
+      inherit
+        name
+        goSum
+        modRoot
+        deleteVendor
+        proxyVendor
+        ;
+
+      strictDeps = true;
+      __structuredAttrs = true;
+
+      nativeBuildInputs = nativeBuildInputs ++ [
+        go
+        gitMinimal
+        cacert
+      ];
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+        "GOPROXY"
+      ];
+
+      configurePhase =
+        args.configurePhase or ''
+          runHook preConfigure
+          export GOCACHE=$TMPDIR/go-cache
+          export GOPATH="$TMPDIR/go"
+          cd "$modRoot"
+          runHook postConfigure
+        '';
+
+      buildPhase =
+        args.buildPhase or (
+          ''
+            runHook preBuild
+          ''
+          + lib.optionalString finalAttrs.deleteVendor ''
+            if [ ! -d vendor ]; then
+              echo "vendor folder does not exist, 'deleteVendor' is not needed"
+              exit 10
+            else
+              rm -rf vendor
+            fi
+          ''
+          + ''
+            if [ -d vendor ]; then
+              echo "vendor folder exists, please set 'vendorHash = null;' in your expression"
+              exit 10
+            fi
+
+            export GIT_SSL_CAINFO=$NIX_SSL_CERT_FILE
+            ${
+              if finalAttrs.proxyVendor then
+                ''
+                  mkdir -p "$GOPATH/pkg/mod/cache/download"
+                  go mod download
+                ''
+              else
+                ''
+                  if (( "''${NIX_DEBUG:-0}" >= 1 )); then
+                    goModVendorFlags+=(-v)
+                  fi
+                  go mod vendor "''${goModVendorFlags[@]}"
+                ''
+            }
+
+            mkdir -p vendor
+
+            runHook postBuild
+          ''
+        );
+
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
+
+          ${
+            if finalAttrs.proxyVendor then
+              ''
+                rm -rf "$GOPATH/pkg/mod/cache/download/sumdb"
+                cp -r --reflink=auto "$GOPATH/pkg/mod/cache/download" $out
+              ''
+            else
+              ''
+                cp -r --reflink=auto vendor $out
+              ''
+          }
+
+          if ! [ "$(ls -A $out)" ]; then
+            echo "vendor folder is empty, please set 'vendorHash = null;' in your expression"
+            exit 10
+          fi
+
+          runHook postInstall
+        '';
+
+      dontFixup = true;
+
+      outputHashMode = "recursive";
+      outputHash =
+        let
+          inherit (finalAttrs) hash;
+        in
+        if hash == "" then lib.fakeHash else hash;
+    };
+}
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 92f0f81adc0a..bafdb90cccf2 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -4,8 +4,20 @@
   gitMinimal,
   lib,
   stdenv,
+  callPackage,
 }:
 
+let
+  fetchGoModules = callPackage ./fetchGoModules.nix {
+    inherit
+      go
+      stdenv
+      cacert
+      gitMinimal
+      ;
+  };
+in
+
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
   excludeDrvArgNames = [
@@ -75,7 +87,7 @@ lib.extendMkDerivation {
         if (finalAttrs.vendorHash == null) then
           ""
         else
-          (stdenv.mkDerivation {
+          (fetchGoModules {
             name =
               let
                 prefix = "${finalAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}"}-";
@@ -88,16 +100,17 @@ lib.extendMkDerivation {
               in
               "${prefix}go-modules${suffix}";
 
-            nativeBuildInputs = (finalAttrs.nativeBuildInputs or [ ]) ++ [
-              go
-              gitMinimal
-              cacert
-            ];
+            nativeBuildInputs = finalAttrs.nativeBuildInputs or [ ];
 
-            strictDeps = true;
-            __structuredAttrs = true;
+            inherit (finalAttrs)
+              src
+              modRoot
+              goSum
+              deleteVendor
+              proxyVendor
+              ;
 
-            inherit (finalAttrs) src modRoot goSum;
+            hash = finalAttrs.vendorHash;
 
             # The following inheritance behavior is not trivial to expect, and some may
             # argue it's not ideal. Changing it may break vendor hashes in Nixpkgs and
@@ -111,95 +124,10 @@ lib.extendMkDerivation {
             postBuild = finalAttrs.modPostBuild or "";
             sourceRoot = finalAttrs.sourceRoot or "";
             setSourceRoot = finalAttrs.setSourceRoot or "";
+            ${if args ? modConfigurePhase then "configurePhase" else null} = args.modConfigurePhase;
+            ${if args ? modBuildPhase then "buildPhase" else null} = args.modBuildPhase;
+            ${if args ? modInstallPhase then "installPhase" else null} = args.modInstallPhase;
             env = finalAttrs.env or { };
-
-            impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-              "GIT_PROXY_COMMAND"
-              "SOCKS_SERVER"
-              "GOPROXY"
-            ];
-
-            configurePhase =
-              args.modConfigurePhase or ''
-                runHook preConfigure
-                export GOCACHE=$TMPDIR/go-cache
-                export GOPATH="$TMPDIR/go"
-                cd "$modRoot"
-                runHook postConfigure
-              '';
-
-            buildPhase =
-              args.modBuildPhase or (
-                ''
-                  runHook preBuild
-                ''
-                + lib.optionalString finalAttrs.deleteVendor ''
-                  if [ ! -d vendor ]; then
-                    echo "vendor folder does not exist, 'deleteVendor' is not needed"
-                    exit 10
-                  else
-                    rm -rf vendor
-                  fi
-                ''
-                + ''
-                  if [ -d vendor ]; then
-                    echo "vendor folder exists, please set 'vendorHash = null;' in your expression"
-                    exit 10
-                  fi
-
-                  export GIT_SSL_CAINFO=$NIX_SSL_CERT_FILE
-                  ${
-                    if finalAttrs.proxyVendor then
-                      ''
-                        mkdir -p "$GOPATH/pkg/mod/cache/download"
-                        go mod download
-                      ''
-                    else
-                      ''
-                        if (( "''${NIX_DEBUG:-0}" >= 1 )); then
-                          goModVendorFlags+=(-v)
-                        fi
-                        go mod vendor "''${goModVendorFlags[@]}"
-                      ''
-                  }
-
-                  mkdir -p vendor
-
-                  runHook postBuild
-                ''
-              );
-
-            installPhase =
-              args.modInstallPhase or ''
-                runHook preInstall
-
-                ${
-                  if finalAttrs.proxyVendor then
-                    ''
-                      rm -rf "$GOPATH/pkg/mod/cache/download/sumdb"
-                      cp -r --reflink=auto "$GOPATH/pkg/mod/cache/download" $out
-                    ''
-                  else
-                    ''
-                      cp -r --reflink=auto vendor $out
-                    ''
-                }
-
-                if ! [ "$(ls -A $out)" ]; then
-                  echo "vendor folder is empty, please set 'vendorHash = null;' in your expression"
-                  exit 10
-                fi
-
-                runHook postInstall
-              '';
-
-            dontFixup = true;
-
-            outputHashMode = "recursive";
-            outputHash = finalAttrs.vendorHash;
-            # Handle empty `vendorHash`; avoid error:
-            # empty hash requires explicit hash algorithm.
-            outputHashAlgo = if finalAttrs.vendorHash == "" then "sha256" else null;
             # in case an overlay clears passthru by accident, don't fail evaluation
           }).overrideAttrs
             (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 454825fca2da..6024d68f8b2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6212,6 +6212,9 @@ with pkgs;
   # the unversioned attributes should always point to the same go version
   go = go_1_27;
   buildGoModule = buildGo127Module;
+  fetchGoModules = callPackage ../build-support/go/fetchGoModules.nix {
+    go = buildPackages.go;
+  };
 
   go_latest = go_1_27;
   buildGoLatestModule = buildGo127Module;
