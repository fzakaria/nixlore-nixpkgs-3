From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] New build-nimble-package and nix-generate-from-nimble utilities
Date: Sun, 01 Sep 2019 11:04:29 +0000
Message-ID: <67878.patch.b4ea95d19145@nixpkgs.nixlore.dev>
In-Reply-To: <67878@nixpkgs.nixlore.dev>
References: <67878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67878/commits/b4ea95d19145b473d5cbe693721d2ad1e535e1d9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Nixpkgs function for building Nimble packages and a script for
generating package expressions.
---
 .../build-nimble-package/default.nix          |  97 +++++++++++
 .../build-nimble-package/setup-hook.sh        |  24 +++
 pkgs/development/nim-modules/default.nix      |  36 ++++
 .../nim-modules/nimble/default.nix            |   2 +
 .../development/nim-modules/nimble/json.patch | 156 ++++++++++++++++++
 .../nix-generate-from-nimble/default.nix      |  29 ++++
 .../nix-generate-from-nimble/generate.sh      |  81 +++++++++
 .../nim-modules/packages/python/default.nix   |  11 ++
 .../nim-modules/packages/python/nimble.json   |  21 +++
 .../nim-modules/packages/python/patch         |  13 ++
 .../nim-modules/packages/rocksdb/default.nix  |  10 ++
 .../nim-modules/packages/rocksdb/nimble.json  |  23 +++
 .../nim-modules/packages/snappy/default.nix   |   8 +
 .../nim-modules/packages/snappy/nimble.json   |  23 +++
 .../nim-modules/packages/spry/default.nix     |  14 ++
 .../nim-modules/packages/spry/nimble.json     |  23 +++
 .../nim-modules/packages/spryvm/default.nix   |   8 +
 .../nim-modules/packages/spryvm/nimble.json   |  23 +++
 .../nim-modules/packages/stew/default.nix     |   7 +
 .../nim-modules/packages/stew/nimble.json     |  30 ++++
 .../nim-modules/packages/tempfile/default.nix |   7 +
 .../nim-modules/packages/tempfile/nimble.json |  34 ++++
 .../nim-modules/packages/ui/default.nix       |   9 +
 .../nim-modules/packages/ui/nimble.json       |  24 +++
 .../nim-modules/packages/ui/ui.patch          |  17 ++
 pkgs/top-level/all-packages.nix               |   3 +
 26 files changed, 733 insertions(+)
 create mode 100644 pkgs/development/nim-modules/build-nimble-package/default.nix
 create mode 100644 pkgs/development/nim-modules/build-nimble-package/setup-hook.sh
 create mode 100644 pkgs/development/nim-modules/default.nix
 create mode 100644 pkgs/development/nim-modules/nimble/json.patch
 create mode 100644 pkgs/development/nim-modules/nix-generate-from-nimble/default.nix
 create mode 100755 pkgs/development/nim-modules/nix-generate-from-nimble/generate.sh
 create mode 100644 pkgs/development/nim-modules/packages/python/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/python/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/python/patch
 create mode 100644 pkgs/development/nim-modules/packages/rocksdb/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/rocksdb/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/snappy/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/snappy/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/spry/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/spry/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/spryvm/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/spryvm/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/stew/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/stew/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/tempfile/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/tempfile/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/ui/default.nix
 create mode 100644 pkgs/development/nim-modules/packages/ui/nimble.json
 create mode 100644 pkgs/development/nim-modules/packages/ui/ui.patch

diff --git a/pkgs/development/nim-modules/build-nimble-package/default.nix b/pkgs/development/nim-modules/build-nimble-package/default.nix
new file mode 100644
index 000000000000..f0c82e1560db
--- /dev/null
+++ b/pkgs/development/nim-modules/build-nimble-package/default.nix
@@ -0,0 +1,97 @@
+{ stdenv, nimble, ... }:
+
+{ nimbleMeta, version, src, nativeBuildInputs ? [ ], propagatedBuildInputs ? [ ]
+, nimbleInputs ? [ ], preHook ? "", configurePhase ? null, buildPhase ? null
+, checkPhase ? null, installPhase ? null, NIX_LDFLAGS ? [ ], nimbleLdFlags ? [ ]
+, nimbleLdPath ? [ ], meta ? { }, ... }@attrs:
+
+let
+  fillMeta = { description ? nimbleMeta.description, homepage ? nimbleMeta.web
+    , maintainers ? [ ], platforms ? stdenv.lib.platforms.unix }@attrs:
+    attrs // {
+      inherit description platforms;
+      inherit (nimbleMeta) license;
+      homepage = nimbleMeta.web;
+      maintainers = [ stdenv.lib.maintainers.ehmry ] ++ maintainers;
+    };
+
+  passthru = {
+    inherit nimbleMeta;
+    nimbleLdFlags =
+      builtins.foldl' (list: pkg: list ++ pkg.passthru.nimbleLdFlags)
+      nimbleLdFlags nimbleInputs;
+    nimbleLdPath =
+      builtins.foldl' (list: pkg: list ++ pkg.passthru.nimbleLdPath)
+      nimbleLdPath nimbleInputs;
+  };
+in stdenv.mkDerivation (attrs // {
+  name = "${nimbleMeta.name}-${version}";
+  inherit version passthru;
+  nimbleMeta = null;
+
+  enableParallelBuilding = true;
+
+  # TODO: the setupHook is slow and hacky because
+  # Nimble tries to write a Nimscript file into the dependency
+  # packages, see "execNimscript" in the Nimble source.
+  setupHook = ./setup-hook.sh;
+
+  nativeBuildInputs = [ nimble ] ++ nativeBuildInputs;
+  propagatedBuildInputs =
+    builtins.foldl' (list: pkg: list ++ pkg.propagatedBuildInputs) nimbleInputs
+    nimbleInputs;
+
+  NIX_LDFLAGS = NIX_LDFLAGS ++ passthru.nimbleLdFlags;
+  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath passthru.nimbleLdPath;
+
+  preHook = ''
+    export HOME="$NIX_BUILD_TOP"
+    export NIMBLE_DIR="$HOME/.nimble"
+    export PATH="$NIMBLE_DIR/bin:$PATH"
+    ${preHook}
+  '';
+
+  configurePhase = if isNull configurePhase then ''
+    runHook preConfigure
+    mkdir -p $NIMBLE_DIR
+    cat <<EOF > $NIMBLE_DIR/packages_official.json
+    ${builtins.toJSON (map (drv: drv.passthru.nimbleMeta) nimbleInputs)}
+    EOF
+    runHook postConfigure
+  '' else
+    buildPhase;
+
+  buildPhase = if isNull buildPhase then ''
+    runHook preBuild
+    nimble install
+    runHook postBuild
+  '' else
+    buildPhase;
+
+  checkPhase = if isNull checkPhase then ''
+    runHook preCheck
+    nimble test
+    runHook postCheck
+  '' else
+    checkPhase;
+
+  installPhase = if isNull installPhase then ''
+    runHook preInstall
+    if [ -d $NIMBLE_DIR/bin ]; then
+        mkdir -p $out
+        cp -aL $NIMBLE_DIR/bin $out/bin
+    fi
+    if [ ! -d $NIMBLE_DIR/pkgs/$name ]; then
+        echo A $name package not found, wrong package version?
+        echo -n "Found packages: "
+        ls $NIMBLE_DIR/pkgs
+        exit 1
+    fi
+    mkdir -p $out/nimble-pkgs
+    cp -a $NIMBLE_DIR/pkgs/$name $out/nimble-pkgs
+    runHook postInstall
+  '' else
+    installPhase;
+
+  meta = fillMeta meta;
+})
diff --git a/pkgs/development/nim-modules/build-nimble-package/setup-hook.sh b/pkgs/development/nim-modules/build-nimble-package/setup-hook.sh
new file mode 100644
index 000000000000..b1992c6fe71b
--- /dev/null
+++ b/pkgs/development/nim-modules/build-nimble-package/setup-hook.sh
@@ -0,0 +1,24 @@
+# Utility function: echo the base name of the given path, with the
+# prefix `HASH-' removed, if present.
+stripHash() {
+    local strippedName
+    # On separate line for `set -e`
+    strippedName="$(basename "$1")"
+    if echo "$strippedName" | grep -q '^[a-z0-9]\{32\}-'; then
+        echo "$strippedName" | cut -c34-
+    else
+        echo "$strippedName"
+    fi
+}
+
+addNimblePackage () {
+	export NIMBLE_DIR="$NIX_BUILD_TOP/.nimble"
+	local NAME=$(stripHash $1)
+	if [ -d "$1/nimble-pkgs/$NAME" ]; then
+		mkdir -p "$NIMBLE_DIR/pkgs"
+		cp -ru "$1/nimble-pkgs/$NAME" "$NIMBLE_DIR/pkgs/"
+		chmod +w -R "$NIMBLE_DIR/pkgs/$NAME"
+	fi
+}
+
+addEnvHooks "$hostOffset" addNimblePackage
diff --git a/pkgs/development/nim-modules/default.nix b/pkgs/development/nim-modules/default.nix
new file mode 100644
index 000000000000..b6c209b28625
--- /dev/null
+++ b/pkgs/development/nim-modules/default.nix
@@ -0,0 +1,36 @@
+{ lib, pkgs, callPackage }:
+
+let
+  extractNimbleMeta = with builtins;
+    let pkgsList = fromJSON (readFile ./packages_official.json);
+    in name: head (filter (pkg: name == pkg.name) pkgsList);
+
+  nimblePackages = self:
+    let
+      callNimblePackge = name: path: args:
+        let
+          nimbleMeta = extractNimbleMeta name;
+          args' = {
+            buildNimblePackage = callPackage ./build-nimble-package args;
+          } // args;
+        in lib.callPackageWith (pkgs // self) path args';
+
+      autoPackages = with builtins;
+        let dir = readDir ./packages;
+        in listToAttrs (filter (x: x != null) (map (name:
+          if (getAttr name dir) != "directory" then
+            null
+          else {
+            inherit name;
+            value = callNimblePackge name (./packages + "/${name}") { };
+          }) (attrNames dir)));
+    in autoPackages // (rec {
+      rocksdb = callNimblePackge "rocksdb" ./packages/rocksdb {
+        inherit (pkgs) rocksdb;
+      };
+
+      snappy =
+        callNimblePackge "snappy" ./packages/snappy { inherit (pkgs) snappy; };
+    });
+
+in lib.fix nimblePackages
diff --git a/pkgs/development/nim-modules/nimble/default.nix b/pkgs/development/nim-modules/nimble/default.nix
index 67d20721ce47..f3ea39c3c5b0 100644
--- a/pkgs/development/nim-modules/nimble/default.nix
+++ b/pkgs/development/nim-modules/nimble/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "1l292d1z9a5wrc1i58znlpxbqvh69pr0qdv9zvhq29lr9vnkx1a2";
   };
 
+  patches = [ ./json.patch ];
+
   enableParallelBuilding = true;
 
   NIX_LDFLAGS = [ "-lcrypto" ];
diff --git a/pkgs/development/nim-modules/nimble/json.patch b/pkgs/development/nim-modules/nimble/json.patch
new file mode 100644
index 000000000000..3835306ad6e2
--- /dev/null
+++ b/pkgs/development/nim-modules/nimble/json.patch
@@ -0,0 +1,156 @@
+diff --git a/src/nimble.nim b/src/nimble.nim
+index 1b01502..744da66 100644
+--- a/src/nimble.nim
++++ b/src/nimble.nim
+@@ -555,12 +555,22 @@ proc search(options: Options) =
+   if needsRefresh(options):
+     raise newException(NimbleError, "Please run nimble refresh.")
+   let pkgList = getPackageList(options)
+-  var found = false
++  var
++    found = false
++    jsonOutput: JsonNode
++  if options.jsonOutput:
++    jsonOutput = newJArray()
+   template onFound {.dirty.} =
+-    echoPackage(pkg)
+-    if options.queryVersions:
+-      echoPackageVersions(pkg)
+-    echo(" ")
++    if options.jsonOutput:
++      let info = pkg.json
++      if options.queryVersions:
++        info["versions"] = packageVersionsJson(pkg)
++      jsonOutput.add info
++    else:
++      echoPackage(pkg)
++      if options.queryVersions:
++        echoPackageVersions(pkg)
++      echo(" ")
+     found = true
+     break forPkg
+ 
+@@ -577,17 +587,35 @@ proc search(options: Options) =
+ 
+   if not found:
+     display("Error", "No package found.", Error, HighPriority)
++  elif options.jsonOutput:
++    echo jsonOutput
+ 
+-proc list(options: Options) =
+-  if needsRefresh(options):
+-    raise newException(NimbleError, "Please run nimble refresh.")
+-  let pkgList = getPackageList(options)
++proc echoList(pkgList: seq[Package], queryVersions: bool) =
+   for pkg in pkgList:
+     echoPackage(pkg)
+-    if options.queryVersions:
++    if queryVersions:
+       echoPackageVersions(pkg)
+     echo(" ")
+ 
++proc jsonList(pkgList: seq[Package], queryVersions: bool) =
++  echo "["
++  for i, pkg in pkgList:
++    let info = pkg.json
++    if queryVersions:
++      info["versions"] = packageVersionsJson(pkg)
++    echo info
++    if i != pkgList.high: echo ","
++  echo "]"
++
++proc list(options: Options) =
++  if needsRefresh(options):
++    raise newException(NimbleError, "Please run nimble refresh.")
++  let pkgList = getPackageList(options)
++  if options.jsonOutput:
++    jsonList(pkgList, options.queryVersions)
++  else:
++    echoList(pkgList, options.queryVersions)
++
+ proc listInstalled(options: Options) =
+   var h = initOrderedTable[string, seq[string]]()
+   let pkgs = getInstalledPkgsMin(options.getPkgsDir(), options)
+diff --git a/src/nimblepkg/download.nim b/src/nimblepkg/download.nim
+index f8954e9..bce7348 100644
+--- a/src/nimblepkg/download.nim
++++ b/src/nimblepkg/download.nim
+@@ -1,7 +1,7 @@
+ # Copyright (C) Dominik Picheta. All rights reserved.
+ # BSD License. Look at license.txt for more info.
+ 
+-import parseutils, os, osproc, strutils, tables, pegs, uri
++import parseutils, os, osproc, strutils, tables, pegs, uri, json
+ 
+ import packageinfo, packageparser, version, tools, common, options, cli
+ 
+@@ -282,3 +282,17 @@ proc echoPackageVersions*(pkg: Package) =
+   of DownloadMethod.hg:
+     echo("  versions:    (Remote tag retrieval not supported by " &
+         pkg.downloadMethod & ")")
++
++proc packageVersionsJson*(pkg: Package): JsonNode =
++  result = newJArray()
++  let downMethod = pkg.downloadMethod.getDownloadMethod()
++  try:
++    case downMethod
++    of DownloadMethod.git:
++        let versions = getTagsListRemote(pkg.url, downMethod).getVersionList()
++        for v in values(versions):
++          result.add %v
++    of DownloadMethod.hg:
++      discard
++  except:
++    discard
+diff --git a/src/nimblepkg/options.nim b/src/nimblepkg/options.nim
+index f49ed04..eaceee8 100644
+--- a/src/nimblepkg/options.nim
++++ b/src/nimblepkg/options.nim
+@@ -13,6 +13,7 @@ type
+     uninstallRevDeps*: bool
+     queryVersions*: bool
+     queryInstalled*: bool
++    jsonOutput*:bool
+     nimbleDir*: string
+     verbosity*: cli.Priority
+     action*: Action
+@@ -104,6 +105,8 @@ Options:
+   -v, --version                   Print version information.
+   -y, --accept                    Accept all interactive prompts.
+   -n, --reject                    Reject all interactive prompts.
++      --json                      Produce JSON formatted output when
++                                  searching or listing packages
+       --ver                       Query remote server for package version
+                                   information when searching or listing packages
+       --nimbleDir:dirname         Set the Nimble directory.
+@@ -297,6 +300,8 @@ proc parseFlag*(flag, val: string, result: var Options, kind = cmdLongOption) =
+         result.queryInstalled = true
+       of "ver":
+         result.queryVersions = true
++      of "json":
++        result.jsonOutput = true
+       else:
+         wasFlagHandled = false
+     of actionInstall:
+diff --git a/src/nimblepkg/packageinfo.nim b/src/nimblepkg/packageinfo.nim
+index c54b97d..ab02590 100644
+--- a/src/nimblepkg/packageinfo.nim
++++ b/src/nimblepkg/packageinfo.nim
+@@ -427,6 +427,17 @@ proc echoPackage*(pkg: Package) =
+     if pkg.web.len > 0:
+       echo("  website:     " & pkg.web)
+ 
++func json*(pkg: Package): JsonNode =
++  result = newJObject()
++  result["name"] = %pkg.name
++  result["url"] = %pkg.url
++  result["method"] = %pkg.downloadMethod
++  result["tags"] = %pkg.tags
++  result["description"] = %pkg.description
++  result["license"] = %pkg.license
++  if pkg.web.len > 0:
++    result["web"] = %pkg.web
++
+ proc getDownloadDirName*(pkg: Package, verRange: VersionRange): string =
+   result = pkg.name
+   let verSimple = getSimpleString(verRange)
diff --git a/pkgs/development/nim-modules/nix-generate-from-nimble/default.nix b/pkgs/development/nim-modules/nix-generate-from-nimble/default.nix
new file mode 100644
index 000000000000..c68065b23c7e
--- /dev/null
+++ b/pkgs/development/nim-modules/nix-generate-from-nimble/default.nix
@@ -0,0 +1,29 @@
+{ stdenvNoCC, makeWrapper, coreutils, jq, nimble, nix-prefetch-git }:
+
+let
+  stdenv = stdenvNoCC;
+  runtimePath = stdenv.lib.makeBinPath [ coreutils jq nimble nix-prefetch-git ];
+in stdenv.mkDerivation rec {
+  name = "nix-generate-from-nimble";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = ./generate.sh;
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${src} $out/bin/$name;
+    wrapProgram $out/bin/$name \
+      --prefix PATH : ${runtimePath} \
+      --set HOME /homeless-shelter
+  '';
+
+  preferLocalBuild = true;
+
+  meta = with stdenv.lib; {
+    description =
+      "Script for generating initial package expressions from Nimble";
+    maintainers = with maintainers; [ ehmry ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/nim-modules/nix-generate-from-nimble/generate.sh b/pkgs/development/nim-modules/nix-generate-from-nimble/generate.sh
new file mode 100755
index 000000000000..ade5bb10a24f
--- /dev/null
+++ b/pkgs/development/nim-modules/nix-generate-from-nimble/generate.sh
@@ -0,0 +1,81 @@
+#! /usr/bin/env bash
+
+set -eu -o pipefail
+
+usage(){
+echo  >&2 "syntax: nix-generate-from-nimble [NIMBLE-PACKAGE-NAME]
+
+Fetch the Nimble package list, prefetch the package source, and generate a
+directory at NIMBLE-PACKAGE-NAME containing an initial Nix package.
+"
+	exit 1
+}
+
+NIMBLE_NAME=
+argi=0
+argfun=""
+for arg; do
+	: $((++argi))
+	case $argi in
+	1) NIMBLE_NAME=$arg;;
+	*) exit 1;;
+	esac
+done
+
+if test -z "$NIMBLE_NAME"; then
+	usage
+fi
+
+HOME=${TMPDIR:=/tmp}/nix-generate-from-nimble
+
+remove_home(){
+	rm -rf ${TMPDIR:=/tmp}/nix-generate-from-nimble
+}
+trap remove_home EXIT
+
+nimble refresh
+
+mkdir -p "$NIMBLE_NAME"
+pushd "$NIMBLE_NAME"
+
+META_NIMBLE=$(
+	nimble search --json --ver "$NIMBLE_NAME" \
+	| jq --compact-output "map(select(.name==\"$NIMBLE_NAME\")) | .[0]")
+
+SRC_METHOD=$(jq ".method" <<< "$META_NIMBLE" | xargs)
+SRC_URL=$(jq ".url" <<< "$META_NIMBLE" | xargs)
+SRC_REV=$(jq '.versions | .[0]' <<< "$META_NIMBLE" | xargs)
+VERSION=$SRC_REV
+
+if [ "$SRC_REV" == "null" ]; then
+	SRC_REV=
+	VERSION=0.1.0
+fi
+
+case "$SRC_METHOD" in
+	git)
+	SRC_FUNC=fetchgit
+	META_SRC=$(nix-prefetch-git --fetch-submodules --quiet $SRC_URL $SRC_REV)
+	;;
+
+	*)
+	echo "Unhandled fetch method \"$SRC_METHOD\""
+	exit 1
+	;;
+esac
+
+test -z "$META_SRC" && exit 1
+
+# Pretty print metadata into 'nimble.json'
+jq <<< "{ \"nimble\": $META_NIMBLE, \"src\": $META_SRC }" > nimble.json
+
+# Create a default.nix
+cat <<-EOF > default.nix
+{ buildNimblePackage, $SRC_FUNC }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "$VERSION";
+  src = $SRC_FUNC { inherit (json.src) url rev sha256 fetchSubmodules; };
+}
+EOF
diff --git a/pkgs/development/nim-modules/packages/python/default.nix b/pkgs/development/nim-modules/packages/python/default.nix
new file mode 100644
index 000000000000..8a0f73358eec
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/python/default.nix
@@ -0,0 +1,11 @@
+{ buildNimblePackage, fetchgit, python2 }:
+let
+  json = with builtins; fromJSON (readFile ./nimble.json);
+  python = python2;
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "1.2";
+  src = fetchgit { inherit (json.src) url rev sha256; };
+  patches = [ ./patch ];
+  nimbleLdFlags = [ "-L${python}/lib" "-l${python.libPrefix}" ];
+}
diff --git a/pkgs/development/nim-modules/packages/python/nimble.json b/pkgs/development/nim-modules/packages/python/nimble.json
new file mode 100644
index 000000000000..6b12d82ad5cb
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/python/nimble.json
@@ -0,0 +1,21 @@
+{
+  "nimble": {
+    "name": "python",
+    "url": "https://github.com/nim-lang/python",
+    "method": "git",
+    "tags": [
+      "wrapper"
+    ],
+    "description": "Wrapper to interface with Python interpreter",
+    "license": "MIT",
+    "web": "https://github.com/nim-lang/python",
+    "versions": []
+  },
+  "src": {
+    "url": "https://github.com/nim-lang/python",
+    "rev": "b7c3b2c447a69fdb0a974ba149062e52182fda08",
+    "date": "2017-10-22T12:06:16+01:00",
+    "sha256": "0lhinsva3l23l9fm1ysq4qach8rnckvan9kcqv6kdqyz9agjhpjs",
+    "fetchSubmodules": false
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/python/patch b/pkgs/development/nim-modules/packages/python/patch
new file mode 100644
index 000000000000..95bca869c764
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/python/patch
@@ -0,0 +1,13 @@
+diff --git a/src/python.nim b/src/python.nim
+index 25c7b84..bb1944b 100644
+--- a/src/python.nim
++++ b/src/python.nim
+@@ -65,7 +65,7 @@ when defined(windows):
+ elif defined(macosx):
+   const dllname = "libpython(2.7|2.6|2.5|2.4|2.3|2.2|2.1|2.0|1.6|1.5).dylib"
+ else: 
+-  const dllver = ".1"
++  const dllver = ""
+   const dllname = "libpython(2.7|2.6|2.5|2.4|2.3|2.2|2.1|2.0|1.6|1.5).so" & 
+                   dllver
+ 
diff --git a/pkgs/development/nim-modules/packages/rocksdb/default.nix b/pkgs/development/nim-modules/packages/rocksdb/default.nix
new file mode 100644
index 000000000000..7fad42dcae90
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/rocksdb/default.nix
@@ -0,0 +1,10 @@
+{ buildNimblePackage, fetchgit, rocksdb, stew, tempfile }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "0.2.0";
+  src = fetchgit { inherit (json.src) url rev sha256; };
+  propagatedBuildInputs = [ rocksdb ];
+  nimbleInputs = [ stew tempfile ];
+  nimbleLdFlags = [ "-L${rocksdb}/lib" ];
+}
diff --git a/pkgs/development/nim-modules/packages/rocksdb/nimble.json b/pkgs/development/nim-modules/packages/rocksdb/nimble.json
new file mode 100644
index 000000000000..9a1a488e561e
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/rocksdb/nimble.json
@@ -0,0 +1,23 @@
+{
+  "nimble": {
+    "name": "rocksdb",
+    "url": "https://github.com/status-im/nim-rocksdb",
+    "method": "git",
+    "tags": [
+      "library",
+      "wrapper",
+      "database"
+    ],
+    "description": "A wrapper for Facebook's RocksDB, an embeddable, persistent key-value store for fast storage",
+    "license": "Apache 2.0 or GPLv2",
+    "web": "https://github.com/status-im/nim-rocksdb",
+    "versions": []
+  },
+  "src": {
+    "url": "https://github.com/status-im/nim-rocksdb",
+    "rev": "08fec021c0f28f63d1221d40a655078b5b923d1b",
+    "date": "2019-08-24T05:01:23+02:00",
+    "sha256": "10d8yp6l6nl9jyiz2k0hz2w57y21xbw5mslsy9ynrszriyppmwq2",
+    "fetchSubmodules": false
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/snappy/default.nix b/pkgs/development/nim-modules/packages/snappy/default.nix
new file mode 100644
index 000000000000..d70a389fb646
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/snappy/default.nix
@@ -0,0 +1,8 @@
+{ buildNimblePackage, fetchgit, snappy }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "0.1.0";
+  src = fetchgit { inherit (json.src) url rev sha256; };
+  propagatedBuildInputs = [ snappy ];
+}
diff --git a/pkgs/development/nim-modules/packages/snappy/nimble.json b/pkgs/development/nim-modules/packages/snappy/nimble.json
new file mode 100644
index 000000000000..fccc1b540673
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/snappy/nimble.json
@@ -0,0 +1,23 @@
+{
+  "nimble": {
+    "name": "snappy",
+    "url": "https://github.com/jangko/snappy",
+    "method": "git",
+    "tags": [
+      "compression",
+      "snappy",
+      "lzw"
+    ],
+    "description": "Nim implementation of Snappy compression algorithm",
+    "license": "MIT",
+    "web": "https://github.com/jangko/snappy",
+    "versions": []
+  },
+  "src": {
+    "url": "https://github.com/jangko/snappy",
+    "rev": "ff70dfbb47ce782bdbc29598a7beba5267b285f0",
+    "date": "2019-01-10T09:42:27+07:00",
+    "sha256": "0rqii9w0yqs07fb2gw9yvgqsx66f1ds97x9zmzwpfdq1n2w10wrz",
+    "fetchSubmodules": false
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/spry/default.nix b/pkgs/development/nim-modules/packages/spry/default.nix
new file mode 100644
index 000000000000..cee0e93ece2d
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/spry/default.nix
@@ -0,0 +1,14 @@
+{ buildNimblePackage, fetchgit, pkgconfig, spryvm, openssl, sqlite, gtk3 }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "0.8.0";
+  src = fetchgit { inherit (json.src) url rev sha256; };
+
+  nativeBuildInputs = [ pkgconfig ];
+  nimbleInputs = [ spryvm ];
+  buildInputs = [ openssl sqlite ];
+
+  NIX_LDFLAGS = [ "-lcrypto" "-lsqlite3" ];
+
+}
diff --git a/pkgs/development/nim-modules/packages/spry/nimble.json b/pkgs/development/nim-modules/packages/spry/nimble.json
new file mode 100644
index 000000000000..6a397d68a8dd
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/spry/nimble.json
@@ -0,0 +1,23 @@
+{
+  "nimble": {
+    "name": "spry",
+    "url": "https://github.com/gokr/spry",
+    "method": "git",
+    "tags": [
+      "language",
+      "library",
+      "scripting"
+    ],
+    "description": "A Smalltalk and Rebol inspired language implemented as an AST interpreter",
+    "license": "MIT",
+    "web": "https://github.com/gokr/spry",
+    "versions": []
+  },
+  "src": {
+    "url": "https://github.com/gokr/spry",
+    "rev": "46783b8f56a4fac2c41a05dfa5cce450ee453f15",
+    "date": "2019-08-27T10:00:26+02:00",
+    "sha256": "00sxckcnjqa7g7ywa1bcqi48h7fjyn2w8vwsvwclh9sp3fpy6jyi",
+    "fetchSubmodules": false
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/spryvm/default.nix b/pkgs/development/nim-modules/packages/spryvm/default.nix
new file mode 100644
index 000000000000..40f8553fefb8
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/spryvm/default.nix
@@ -0,0 +1,8 @@
+{ buildNimblePackage, fetchgit, rocksdb, snappy, python, ui }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "0.8.0";
+  src = fetchgit { inherit (json.src) url rev sha256; };
+  nimbleInputs = [ rocksdb snappy python ui ];
+}
diff --git a/pkgs/development/nim-modules/packages/spryvm/nimble.json b/pkgs/development/nim-modules/packages/spryvm/nimble.json
new file mode 100644
index 000000000000..2a59ae8e2c9b
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/spryvm/nimble.json
@@ -0,0 +1,23 @@
+{
+  "nimble": {
+    "name": "spryvm",
+    "url": "https://github.com/gokr/spryvm",
+    "method": "git",
+    "tags": [
+      "interpreter",
+      "language",
+      "spry"
+    ],
+    "description": "Homoiconic dynamic language interpreter in Nim",
+    "license": "MIT",
+    "web": "https://github.com/gokr/spryvm",
+    "versions": []
+  },
+  "src": {
+    "url": "https://github.com/gokr/spryvm",
+    "rev": "432b48d4f55d2578ef6dd9f85387450c221bd9ac",
+    "date": "2019-08-14T23:41:35+02:00",
+    "sha256": "1awiv1ibiz66yx6gf6c323sss66vk5r1wlmc7d7b7zydp01idkd5",
+    "fetchSubmodules": false
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/stew/default.nix b/pkgs/development/nim-modules/packages/stew/default.nix
new file mode 100644
index 000000000000..ca43bb61b226
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/stew/default.nix
@@ -0,0 +1,7 @@
+{ buildNimblePackage, fetchgit }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "0.1.0";
+  src = fetchgit { inherit (json.src) url rev sha256; };
+}
diff --git a/pkgs/development/nim-modules/packages/stew/nimble.json b/pkgs/development/nim-modules/packages/stew/nimble.json
new file mode 100644
index 000000000000..1e858cf7f79f
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/stew/nimble.json
@@ -0,0 +1,30 @@
+{
+  "nimble": {
+    "name": "stew",
+    "url": "https://github.com/status-im/nim-stew",
+    "method": "git",
+    "tags": [
+      "library",
+      "backports",
+      "shims",
+      "ranges",
+      "bitwise",
+      "bitops",
+      "endianness",
+      "bytes",
+      "blobs",
+      "pointer-arithmetic"
+    ],
+    "description": "stew is collection of utilities, std library extensions and budding libraries that are frequently used at Status, but are too small to deserve their own git repository.",
+    "license": "Apache License 2.0",
+    "web": "https://github.com/status-im/nim-stew",
+    "versions": []
+  },
+  "src": {
+    "url": "https://github.com/status-im/nim-stew",
+    "rev": "a81d1fac850119c2ede9f3997332fa9f0a2ad3d8",
+    "date": "2019-08-24T20:42:13+02:00",
+    "sha256": "1h5gajsb871lbjdz6iy75n6gkjcjaf0s4xvczgxqfwhx73mg1bp0",
+    "fetchSubmodules": false
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/tempfile/default.nix b/pkgs/development/nim-modules/packages/tempfile/default.nix
new file mode 100644
index 000000000000..c6ac89711829
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/tempfile/default.nix
@@ -0,0 +1,7 @@
+{ buildNimblePackage, fetchgit }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "0.1.2";
+  src = fetchgit { inherit (json.src) url rev sha256; };
+}
diff --git a/pkgs/development/nim-modules/packages/tempfile/nimble.json b/pkgs/development/nim-modules/packages/tempfile/nimble.json
new file mode 100644
index 000000000000..9bc7b6ce9b7e
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/tempfile/nimble.json
@@ -0,0 +1,34 @@
+{
+  "nimble": {
+    "name": "tempfile",
+    "url": "https://github.com/OpenSystemsLab/tempfile.nim",
+    "method": "git",
+    "tags": [
+      "temp",
+      "mktemp",
+      "make",
+      "mk",
+      "mkstemp",
+      "mkdtemp"
+    ],
+    "description": "Temporary files and directories",
+    "license": "MIT",
+    "web": "https://github.com/OpenSystemsLab/tempfile.nim",
+    "versions": [
+      "v0.1.2",
+      "0.1.7",
+      "v.0.1.3",
+      "v0.1.4",
+      "0.1.5",
+      "0.1.6",
+      "v0.1.1"
+    ]
+  },
+  "src": {
+    "url": "https://github.com/OpenSystemsLab/tempfile.nim",
+    "rev": "91d55977881ce311ac2d1d187833d0b06db16f6b",
+    "date": "2015-10-31T10:11:21+07:00",
+    "sha256": "00frgl1gx2qxj0ql9b3qr3sa7cvgv0q0mlr0zkqdp50hhq653d4v",
+    "fetchSubmodules": false
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/ui/default.nix b/pkgs/development/nim-modules/packages/ui/default.nix
new file mode 100644
index 000000000000..8bb0a1630e06
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/ui/default.nix
@@ -0,0 +1,9 @@
+{ buildNimblePackage, fetchgit, pkgconfig, gtk3, libui }:
+let json = with builtins; fromJSON (readFile ./nimble.json);
+in (buildNimblePackage {
+  nimbleMeta = json.nimble;
+  version = "0.9.4";
+  src = fetchgit { inherit (json.src) url rev sha256 fetchSubmodules; };
+}) // {
+  propagatedBuildInputs = [ gtk3 libui ];
+}
diff --git a/pkgs/development/nim-modules/packages/ui/nimble.json b/pkgs/development/nim-modules/packages/ui/nimble.json
new file mode 100644
index 000000000000..c2f621604c86
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/ui/nimble.json
@@ -0,0 +1,24 @@
+{
+  "nimble": {
+    "name": "ui",
+    "url": "https://github.com/nim-lang/ui",
+    "method": "git",
+    "tags": [
+      "library",
+      "GUI",
+      "libui",
+      "toolkit"
+    ],
+    "description": "A wrapper for libui",
+    "license": "MIT",
+    "web": "https://github.com/nim-lang/ui",
+    "versions": []
+  },
+  "src": {
+    "url": "https://github.com/nim-lang/ui",
+    "rev": "1593af4357b41d1343ae939767cd735531c35749",
+    "date": "2019-06-06T13:10:14+02:00",
+    "sha256": "1pc32lws46r3hd74pfhi9xz7mdz460va2b2if1vjngnmsya04s7s",
+    "fetchSubmodules": true
+  }
+}
diff --git a/pkgs/development/nim-modules/packages/ui/ui.patch b/pkgs/development/nim-modules/packages/ui/ui.patch
new file mode 100644
index 000000000000..be238c47fe88
--- /dev/null
+++ b/pkgs/development/nim-modules/packages/ui/ui.patch
@@ -0,0 +1,17 @@
+diff --git a/ui/rawui.nim b/ui/rawui.nim
+index 151d435..c3c6969 100644
+--- a/ui/rawui.nim
++++ b/ui/rawui.nim
+@@ -15,10 +15,8 @@ else:
+     # thanks to 'import math' missing linking flags are added
+     import math
+     from strutils import replace
+-    const cflags = (staticExec"pkg-config --cflags gtk+-3.0").replace('\L', ' ')
+-    const lflags = (staticExec"pkg-config --libs gtk+-3.0").replace('\L', ' ')
+-    {.passC: cflags.}
+-    {.passL: lflags.}
++    {.passC: staticExec("pkg-config --cflags gtk+-3.0").}
++    {.passL: staticExec("pkg-config --libs gtk+-3.0").}
+ 
+   {.compile: ("./libui/common/*.c", "common_$#.obj").}
+   when defined(windows):
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d076ef4acd01..443d42216e26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8247,7 +8247,10 @@ in
   mozart = mozart-binary;
 
   nim = callPackage ../development/compilers/nim { };
+  nimPackages = callPackage ../development/nim-modules { };
   nimble = callPackage ../development/nim-modules/nimble { };
+  nix-generate-from-nimble = callPackage
+    ../development/nim-modules/nix-generate-from-nimble { };
 
   nrpl = callPackage ../development/tools/nrpl { };
 
