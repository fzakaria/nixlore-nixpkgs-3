From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoPackage: add overrideGoAttrs
Date: Thu, 27 Sep 2018 15:36:56 +0000
Message-ID: <47425.patch.e2303929e48f@nixpkgs.nixlore.dev>
In-Reply-To: <47425@nixpkgs.nixlore.dev>
References: <47425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47425/commits/e2303929e48fe3cf0ecf26577b4b80472440795a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows, eg, patches that require extraSrcs to be applied to Go
packages. It's similar to `overridePythonAttrs`, and to the
`overrideRustAttrs` function I propose in
https://github.com/NixOS/nixpkgs/pull/46842.
---
 .../go-modules/generic/default.nix            | 425 +++++++++---------
 1 file changed, 218 insertions(+), 207 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 9b6f80e0f837..f088bdb1b099 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -1,229 +1,240 @@
 { go, govers, parallel, lib, fetchgit, fetchhg, fetchbzr, rsync
 , removeReferencesTo, fetchFromGitHub }:
 
-{ name, buildInputs ? [], nativeBuildInputs ? [], passthru ? {}, preFixup ? ""
-, shellHook ? ""
+with builtins;
 
-# We want parallel builds by default
-, enableParallelBuilding ? true
+let
+  buildGoPackage =
+    { name, buildInputs ? [], nativeBuildInputs ? [], passthru ? {}
+    , preFixup ? "", shellHook ? ""
 
-# Disabled flag
-, disabled ? false
+    # We want parallel builds by default
+    , enableParallelBuilding ? true
 
-# Go import path of the package
-, goPackagePath
+    # Disabled flag
+    , disabled ? false
 
-# Go package aliases
-, goPackageAliases ? [ ]
+    # Go import path of the package
+    , goPackagePath
 
-# Extra sources to include in the gopath
-, extraSrcs ? [ ]
+    # Go package aliases
+    , goPackageAliases ? [ ]
 
-# Extra gopaths containing src subfolder
-# with sources to include in the gopath
-, extraSrcPaths ? [ ]
+    # Extra sources to include in the gopath
+    , extraSrcs ? [ ]
 
-# go2nix dependency file
-, goDeps ? null
+    # Extra gopaths containing src subfolder
+    # with sources to include in the gopath
+    , extraSrcPaths ? [ ]
 
-, dontRenameImports ? false
+    # go2nix dependency file
+    , goDeps ? null
 
-# Do not enable this without good reason
-# IE: programs coupled with the compiler
-, allowGoReference ? false
+    , dontRenameImports ? false
 
-, meta ? {}, ... } @ args':
+    # Do not enable this without good reason
+    # IE: programs coupled with the compiler
+    , allowGoReference ? false
 
-if disabled then throw "${name} not supported for go ${go.meta.branch}" else
+    , meta ? {}, ... } @ args':
 
-with builtins;
+    if disabled then throw "${name} not supported for go ${go.meta.branch}" else
 
-let
-  args = lib.filterAttrs (name: _: name != "extraSrcs") args';
+    with builtins;
 
-  removeReferences = [ ] ++ lib.optional (!allowGoReference) go;
-
-  removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
-
-  dep2src = goDep:
-    {
-      inherit (goDep) goPackagePath;
-      src = if goDep.fetch.type == "git" then
-        fetchgit {
-          inherit (goDep.fetch) url rev sha256;
-        }
-      else if goDep.fetch.type == "hg" then
-        fetchhg {
-          inherit (goDep.fetch) url rev sha256;
-        }
-      else if goDep.fetch.type == "bzr" then
-        fetchbzr {
-          inherit (goDep.fetch) url rev sha256;
-        }
-      else if goDep.fetch.type == "FromGitHub" then
-        fetchFromGitHub {
-          inherit (goDep.fetch) owner repo rev sha256;
+    let
+      args = lib.filterAttrs (name: _: name != "extraSrcs") args';
+
+      removeReferences = [ ] ++ lib.optional (!allowGoReference) go;
+
+      removeExpr = refs:
+        "remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}";
+
+      dep2src = goDep:
+        {
+          inherit (goDep) goPackagePath;
+          src = if goDep.fetch.type == "git" then
+            fetchgit {
+              inherit (goDep.fetch) url rev sha256;
+            }
+          else if goDep.fetch.type == "hg" then
+            fetchhg {
+              inherit (goDep.fetch) url rev sha256;
+            }
+          else if goDep.fetch.type == "bzr" then
+            fetchbzr {
+              inherit (goDep.fetch) url rev sha256;
+            }
+          else if goDep.fetch.type == "FromGitHub" then
+            fetchFromGitHub {
+              inherit (goDep.fetch) owner repo rev sha256;
+            }
+          else abort "Unrecognized package fetch type: ${goDep.fetch.type}";
+        };
+
+      importGodeps = { depsFile }:
+        map dep2src (import depsFile);
+
+      goPath = if goDeps != null
+               then importGodeps { depsFile = goDeps; } ++ extraSrcs
+               else extraSrcs;
+    in
+
+    go.stdenv.mkDerivation (
+      (builtins.removeAttrs args [ "goPackageAliases" "disabled" ]) // {
+
+      inherit name;
+      nativeBuildInputs = [ removeReferencesTo go parallel ]
+        ++ (lib.optional (!dontRenameImports) govers) ++ nativeBuildInputs;
+      buildInputs = [ go ] ++ buildInputs;
+
+      configurePhase = args.configurePhase or ''
+        runHook preConfigure
+
+        # Extract the source
+        cd "$NIX_BUILD_TOP"
+        mkdir -p "go/src/$(dirname "$goPackagePath")"
+        mv "$sourceRoot" "go/src/$goPackagePath"
+
+      '' + lib.flip lib.concatMapStrings goPath ({ src, goPackagePath }: ''
+        mkdir goPath
+        (cd goPath; unpackFile "${src}")
+        mkdir -p "go/src/$(dirname "${goPackagePath}")"
+        chmod -R u+w goPath/*
+        mv goPath/* "go/src/${goPackagePath}"
+        rmdir goPath
+
+      '') + (lib.optionalString (extraSrcPaths != []) ''
+        ${rsync}/bin/rsync -a ${lib.concatMapStringsSep " " (p: "${p}/src") extraSrcPaths} go
+
+      '') + ''
+        export GOPATH=$NIX_BUILD_TOP/go:$GOPATH
+
+        runHook postConfigure
+      '';
+
+      renameImports = args.renameImports or (
+        let
+          inputsWithAliases = lib.filter (x: x ? goPackageAliases)
+            (buildInputs ++ (args.propagatedBuildInputs or [ ]));
+          rename = to: from: "echo Renaming '${from}' to '${to}'; govers -d -m ${from} ${to}";
+          renames = p: lib.concatMapStringsSep "\n" (rename p.goPackagePath) p.goPackageAliases;
+        in lib.concatMapStringsSep "\n" renames inputsWithAliases);
+
+      buildPhase = args.buildPhase or ''
+        runHook preBuild
+
+        runHook renameImports
+
+        buildGoDir() {
+          local d; local cmd;
+          cmd="$1"
+          d="$2"
+          . $TMPDIR/buildFlagsArray
+          echo "$d" | grep -q "\(/_\|examples\|Godeps\)" && return 0
+          [ -n "$excludedPackages" ] && echo "$d" | grep -q "$excludedPackages" && return 0
+          local OUT
+          if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v $d 2>&1)"; then
+            if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
+              echo "$OUT" >&2
+              return 1
+            fi
+          fi
+          if [ -n "$OUT" ]; then
+            echo "$OUT" >&2
+          fi
+          return 0
         }
-      else abort "Unrecognized package fetch type: ${goDep.fetch.type}";
-    };
-
-  importGodeps = { depsFile }:
-    map dep2src (import depsFile);
-
-  goPath = if goDeps != null then importGodeps { depsFile = goDeps; } ++ extraSrcs
-                             else extraSrcs;
-in
 
-go.stdenv.mkDerivation (
-  (builtins.removeAttrs args [ "goPackageAliases" "disabled" ]) // {
-
-  inherit name;
-  nativeBuildInputs = [ removeReferencesTo go parallel ]
-    ++ (lib.optional (!dontRenameImports) govers) ++ nativeBuildInputs;
-  buildInputs = [ go ] ++ buildInputs;
-
-  configurePhase = args.configurePhase or ''
-    runHook preConfigure
-
-    # Extract the source
-    cd "$NIX_BUILD_TOP"
-    mkdir -p "go/src/$(dirname "$goPackagePath")"
-    mv "$sourceRoot" "go/src/$goPackagePath"
-
-  '' + lib.flip lib.concatMapStrings goPath ({ src, goPackagePath }: ''
-    mkdir goPath
-    (cd goPath; unpackFile "${src}")
-    mkdir -p "go/src/$(dirname "${goPackagePath}")"
-    chmod -R u+w goPath/*
-    mv goPath/* "go/src/${goPackagePath}"
-    rmdir goPath
-
-  '') + (lib.optionalString (extraSrcPaths != []) ''
-    ${rsync}/bin/rsync -a ${lib.concatMapStringsSep " " (p: "${p}/src") extraSrcPaths} go
-
-  '') + ''
-    export GOPATH=$NIX_BUILD_TOP/go:$GOPATH
+        getGoDirs() {
+          local type;
+          type="$1"
+          if [ -n "$subPackages" ]; then
+            echo "$subPackages" | sed "s,\(^\| \),\1$goPackagePath/,g"
+          else
+            pushd "$NIX_BUILD_TOP/go/src" >/dev/null
+            find "$goPackagePath" -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort | uniq
+            popd >/dev/null
+          fi
+        }
 
-    runHook postConfigure
-  '';
+        if (( "''${NIX_DEBUG:-0}" >= 1 )); then
+          buildFlagsArray+=(-x)
+        fi
 
-  renameImports = args.renameImports or (
-    let
-      inputsWithAliases = lib.filter (x: x ? goPackageAliases)
-        (buildInputs ++ (args.propagatedBuildInputs or [ ]));
-      rename = to: from: "echo Renaming '${from}' to '${to}'; govers -d -m ${from} ${to}";
-      renames = p: lib.concatMapStringsSep "\n" (rename p.goPackagePath) p.goPackageAliases;
-    in lib.concatMapStringsSep "\n" renames inputsWithAliases);
-
-  buildPhase = args.buildPhase or ''
-    runHook preBuild
-
-    runHook renameImports
-
-    buildGoDir() {
-      local d; local cmd;
-      cmd="$1"
-      d="$2"
-      . $TMPDIR/buildFlagsArray
-      echo "$d" | grep -q "\(/_\|examples\|Godeps\)" && return 0
-      [ -n "$excludedPackages" ] && echo "$d" | grep -q "$excludedPackages" && return 0
-      local OUT
-      if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v $d 2>&1)"; then
-        if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
-          echo "$OUT" >&2
-          return 1
+        if [ ''${#buildFlagsArray[@]} -ne 0 ]; then
+          declare -p buildFlagsArray > $TMPDIR/buildFlagsArray
+        else
+          touch $TMPDIR/buildFlagsArray
         fi
-      fi
-      if [ -n "$OUT" ]; then
-        echo "$OUT" >&2
-      fi
-      return 0
-    }
-
-    getGoDirs() {
-      local type;
-      type="$1"
-      if [ -n "$subPackages" ]; then
-        echo "$subPackages" | sed "s,\(^\| \),\1$goPackagePath/,g"
-      else
-        pushd "$NIX_BUILD_TOP/go/src" >/dev/null
-        find "$goPackagePath" -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort | uniq
-        popd >/dev/null
-      fi
-    }
-
-    if (( "''${NIX_DEBUG:-0}" >= 1 )); then
-      buildFlagsArray+=(-x)
-    fi
-
-    if [ ''${#buildFlagsArray[@]} -ne 0 ]; then
-      declare -p buildFlagsArray > $TMPDIR/buildFlagsArray
-    else
-      touch $TMPDIR/buildFlagsArray
-    fi
-    export -f buildGoDir # parallel needs to see the function
-    if [ -z "$enableParallelBuilding" ]; then
-        export NIX_BUILD_CORES=1
-    fi
-    getGoDirs "" | parallel -j $NIX_BUILD_CORES buildGoDir install
-
-    runHook postBuild
-  '';
-
-  checkPhase = args.checkPhase or ''
-    runHook preCheck
-
-    getGoDirs test | parallel -j $NIX_BUILD_CORES buildGoDir test
-
-    runHook postCheck
-  '';
-
-  installPhase = args.installPhase or ''
-    runHook preInstall
-
-    mkdir -p $bin
-    dir="$NIX_BUILD_TOP/go/bin"
-    [ -e "$dir" ] && cp -r $dir $bin
-
-    runHook postInstall
-  '';
-
-  preFixup = preFixup + ''
-    find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' + || true
-  '';
-
-  # Disable go cache, which is not reused in nix anyway
-  GOCACHE = "off";
-
-  shellHook = ''
-    d=$(mktemp -d "--suffix=-$name")
-  '' + toString (map (dep: ''
-     mkdir -p "$d/src/$(dirname "${dep.goPackagePath}")"
-     ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
-  ''
-  ) goPath) + ''
-    export GOPATH=${lib.concatStringsSep ":" ( ["$d"] ++ ["$GOPATH"] ++ ["$PWD"] ++ extraSrcPaths)}
-  '' + shellHook;
-
-  disallowedReferences = lib.optional (!allowGoReference) go
-    ++ lib.optional (!dontRenameImports) govers;
-
-  passthru = passthru //
-    { inherit go; } //
-    lib.optionalAttrs (goPackageAliases != []) { inherit goPackageAliases; };
-
-  enableParallelBuilding = enableParallelBuilding;
-
-  # I prefer to call this dev but propagatedBuildInputs expects $out to exist
-  outputs = args.outputs or [ "bin" "out" ];
-
-  meta = {
-    # Add default meta information
-    homepage = "https://${goPackagePath}";
-    platforms = go.meta.platforms or lib.platforms.all;
-  } // meta // {
-    # add an extra maintainer to every package
-    maintainers = (meta.maintainers or []) ++
-                  [ lib.maintainers.ehmry lib.maintainers.lethalman ];
-  };
-})
+        export -f buildGoDir # parallel needs to see the function
+        if [ -z "$enableParallelBuilding" ]; then
+            export NIX_BUILD_CORES=1
+        fi
+        getGoDirs "" | parallel -j $NIX_BUILD_CORES buildGoDir install
+
+        runHook postBuild
+      '';
+
+      checkPhase = args.checkPhase or ''
+        runHook preCheck
+
+        getGoDirs test | parallel -j $NIX_BUILD_CORES buildGoDir test
+
+        runHook postCheck
+      '';
+
+      installPhase = args.installPhase or ''
+        runHook preInstall
+
+        mkdir -p $bin
+        dir="$NIX_BUILD_TOP/go/bin"
+        [ -e "$dir" ] && cp -r $dir $bin
+
+        runHook postInstall
+      '';
+
+      preFixup = preFixup + ''
+        find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' + || true
+      '';
+
+      # Disable go cache, which is not reused in nix anyway
+      GOCACHE = "off";
+
+      shellHook = ''
+        d=$(mktemp -d "--suffix=-$name")
+      '' + toString (map (dep: ''
+         mkdir -p "$d/src/$(dirname "${dep.goPackagePath}")"
+         ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
+      ''
+      ) goPath) + ''
+        export GOPATH=${lib.concatStringsSep ":" ( ["$d"] ++ ["$GOPATH"] ++ ["$PWD"] ++ extraSrcPaths)}
+      '' + shellHook;
+
+      disallowedReferences = lib.optional (!allowGoReference) go
+        ++ lib.optional (!dontRenameImports) govers;
+
+      passthru = passthru //
+        { inherit go; } //
+        lib.optionalAttrs (goPackageAliases != []) { inherit goPackageAliases; };
+
+      enableParallelBuilding = enableParallelBuilding;
+
+      # I prefer to call this dev but propagatedBuildInputs expects $out to
+      # exist
+      outputs = args.outputs or [ "bin" "out" ];
+
+      meta = {
+        # Add default meta information
+        homepage = "https://${goPackagePath}";
+        platforms = go.meta.platforms or lib.platforms.all;
+      } // meta // {
+        # add an extra maintainer to every package
+        maintainers = (meta.maintainers or []) ++
+                      [ lib.maintainers.ehmry lib.maintainers.lethalman ];
+      };
+    }) // {
+      overrideGoAttrs = f: buildGoPackage (args // (f args));
+    };
+
+in buildGoPackage
