From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] mastodon: remove use of <nixpkgs> and fix update script
Date: Thu, 30 Jan 2020 05:17:30 +0000
Message-ID: <78810.patch.f0552f227db9@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/f0552f227db9970a198bc0828e29c6b215e43ec8
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/default.nix          |   4 +-
 pkgs/servers/mastodon/source-patched.nix   |  14 ---
 pkgs/servers/mastodon/source-unpatched.nix |   9 --
 pkgs/servers/mastodon/source.nix           |  14 +++
 pkgs/servers/mastodon/update.nix           |  21 +++++
 pkgs/servers/mastodon/update.sh            | 102 +++++++++++++++++----
 6 files changed, 122 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/servers/mastodon/source-patched.nix
 delete mode 100644 pkgs/servers/mastodon/source-unpatched.nix
 create mode 100644 pkgs/servers/mastodon/source.nix
 create mode 100644 pkgs/servers/mastodon/update.nix

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index 72f8a8669294..47526613937e 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -15,7 +15,7 @@ in stdenv.mkDerivation rec {
 
   # Using overrideAttrs on src does not build the gems and modules with the overridden src.
   # Putting the callPackage up in the arguments list also does not work.
-  src = if srcOverride != null then srcOverride else callPackage ./source-patched.nix {};
+  src = if srcOverride != null then srcOverride else callPackage ./source.nix {};
 
   mastodon-gems = bundlerEnv {
     name = "${pname}-gems-${version}";
@@ -70,7 +70,7 @@ in stdenv.mkDerivation rec {
     '';
   };
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = callPackage ./update.nix {};
 
   buildPhase = ''
     if [ "$(ls ${mastodon-js-modules}/libexec/* | grep node_modules)" ]; then
diff --git a/pkgs/servers/mastodon/source-patched.nix b/pkgs/servers/mastodon/source-patched.nix
deleted file mode 100644
index b8bf71c79e21..000000000000
--- a/pkgs/servers/mastodon/source-patched.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ runCommand, jq }:
-
-let
-  src = import ./source-unpatched.nix;
-  version = import ./version.nix;
-
-in
-  runCommand "mastodon-src-patched" {
-    buildInputs = [ jq ];
-  } ''
-    cp -r ${src} $out
-    chmod -R u+w $out
-    jq ". + {version: \"${version}\"}" ${src}/package.json > "$out/package.json"
-  ''
diff --git a/pkgs/servers/mastodon/source-unpatched.nix b/pkgs/servers/mastodon/source-unpatched.nix
deleted file mode 100644
index 46d6452bea01..000000000000
--- a/pkgs/servers/mastodon/source-unpatched.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-let
-  pkgs = import <nixpkgs> {};
-in
-  pkgs.fetchFromGitHub {
-    owner = "tootsuite";
-    repo = "mastodon";
-    rev = "c4118ba71ba31e408c02d289e111326ccc6f6aa2";
-    sha256 = "11vljzarhgs6hik6qhimlaimqm5ysljf9jm402r5fpy6axh6yksc";
-  }
\ No newline at end of file
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
new file mode 100644
index 000000000000..1dc5d320cf3b
--- /dev/null
+++ b/pkgs/servers/mastodon/source.nix
@@ -0,0 +1,14 @@
+{ fetchgit, runCommand, jq }: let
+  src = fetchgit {
+    url = "https://github.com/tootsuite/mastodon.git";
+    rev = "v3.0.1";
+    sha256 = "11vljzarhgs6hik6qhimlaimqm5ysljf9jm402r5fpy6axh6yksc";
+  };
+  version = import ./version.nix;
+in runCommand "mastodon-source" { buildInputs = [ jq ]; } ''
+  cp -r ${src} $out
+  chmod -R u+w $out
+  if [ $(jq .version ${src}/package.json) == "null" ]; then
+    jq ". + {version: \"${version}\"}" ${src}/package.json > $out/package.json
+  fi
+''
diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
new file mode 100644
index 000000000000..a26b79240291
--- /dev/null
+++ b/pkgs/servers/mastodon/update.nix
@@ -0,0 +1,21 @@
+{ pkgs, stdenv, lib, makeWrapper, yarn2nix, bundix, coreutils,
+  nix-prefetch-github, gnused, jq }:
+stdenv.mkDerivation rec {
+  name = "mastodon-update-script";
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ${./update.sh} $out/bin/update.sh
+    patchShebangs $out/bin/update.sh
+    wrapProgram $out/bin/update.sh --prefix PATH : ${lib.makeBinPath buildInputs}
+  '';
+  phases = [ "installPhase" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ yarn2nix bundix coreutils nix-prefetch-github gnused jq ];
+
+  meta = {
+    maintainers = with stdenv.lib.maintainers; [ happy-river ];
+    description = "Utility to generate Nix expressions for Mastodon's dependencies";
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
index fd05efdc1907..ba9b10ff5d7c 100755
--- a/pkgs/servers/mastodon/update.sh
+++ b/pkgs/servers/mastodon/update.sh
@@ -1,25 +1,93 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p stdenv nix-prefetch-github yarn2nix bundix coreutils jq curl nix git gawk gnused
-set -ve
+#!/bin/sh
+set -e
 
-OWNER="tootsuite"
-REPO="mastodon"
+URL=https://github.com/tootsuite/mastodon.git
 
-rm -f gemset.nix yarn.nix version.nix source-unpatched.nix package.json
+POSITIONAL=()
+while [[ $# -gt 0 ]]; do
+    key="$1"
+
+    case $key in
+        --url)
+        URL="$2"
+        shift # past argument
+        shift # past value
+        ;;
+        --ver)
+        VERSION="$2"
+        shift # past argument
+        shift # past value
+        ;;
+        *)    # unknown option
+        POSITIONAL+=("$1")
+        shift # past argument
+        ;;
+    esac
+done
+
+if [[ -z "$VERSION" || -n "$POSITIONAL" ]]; then
+    echo "Usage: update.sh [--url URL] --ver VERSION"
+    echo "URL may be any path acceptable to 'git clone' and VERSION any revision"
+    echo "acceptable to 'git checkout'.  If URL is not provided, it defaults"
+    echo "to https://github.com/tootsuite/mastodon.git."
+    exit 1
+fi
+
+rm -f gemset.nix yarn.nix version.nix source.nix package.json
 TARGET_DIR="$PWD"
-VERSION="$(curl https://api.github.com/repos/$OWNER/$REPO/releases/latest | jq -r .tag_name)"
+
+
+WORK_DIR=$(mktemp -d)
+
+# Check that working directory was created.
+if [[ ! "$WORK_DIR" || ! -d "$WORK_DIR" ]]; then
+  echo "Could not create temporary directory"
+  exit 1
+fi
+
+# Delete the working directory on exit.
+function cleanup {
+  rm -rf "$WORK_DIR"
+}
+trap cleanup EXIT
+
+echo "Fetching source code from $URL"
+JSON=$(nix-prefetch-git --url "$URL" --rev "$VERSION" --quiet)
+SHA=$(echo $JSON | jq -r .sha256)
+
+echo "Creating version.nix"
 echo \"$VERSION\" | sed 's/^"v/"/' > version.nix
 
-nix-prefetch-github tootsuite mastodon --rev $VERSION --nix > "$TARGET_DIR/source-unpatched.nix"
-SOURCE_DIR="$(nix-build -E '(import <nixpkgs> {}).callPackage ./source-patched.nix {}')"
+echo "Creating source.nix"
+# yarn2nix and mkYarnPackage want the version to be present in
+# package.json. Mastodon itself does not include the version in
+# package.json but at least one fork (Soapbox) does.
+cat > source.nix << EOF
+{ fetchgit, runCommand, jq }: let
+  src = fetchgit {
+    url = "$URL";
+    rev = "$VERSION";
+    sha256 = "$SHA";
+  };
+  version = import ./version.nix;
+in runCommand "mastodon-source" { buildInputs = [ jq ]; } ''
+  cp -r \${src} \$out
+  chmod -R u+w \$out
+  if [ \$(jq .version \${src}/package.json) == "null" ]; then
+    jq ". + {version: \"\${version}\"}" \${src}/package.json > \$out/package.json
+  fi
+''
+EOF
 
-# create gemset.nix
-bundix --lockfile="$SOURCE_DIR/Gemfile.lock" --gemfile="$SOURCE_DIR/Gemfile"
+SOURCE_DIR="$(nix-build --no-out-link -E '(import <nixpkgs> {}).callPackage ./source.nix {}')"
 
-# create yarn.nix
-cd "$SOURCE_DIR"
-yarn2nix > "$TARGET_DIR/yarn.nix"
-sed "s/https___.*_//g" -i "$TARGET_DIR/yarn.nix"
+echo "Creating gemset.nix"
+bundix --lockfile="$SOURCE_DIR/Gemfile.lock" --gemfile="$SOURCE_DIR/Gemfile"
 
-# create package.json
-cp "$SOURCE_DIR/package.json" "$TARGET_DIR/package.json"
+echo "Creating yarn.nix"
+cp -r $SOURCE_DIR/* $WORK_DIR
+chmod -R u+w $WORK_DIR
+cd $WORK_DIR
+yarn2nix > $TARGET_DIR/yarn.nix
+sed "s/https___.*_//g" -i $TARGET_DIR/yarn.nix
+cp $WORK_DIR/package.json $TARGET_DIR
