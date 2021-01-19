From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our `element-desktop` is not built with encrypted chat search support
Date: Tue, 19 Jan 2021 01:09:16 +0000
Message-ID: <87752.c762539058@nixpkgs.nixlore.dev>
In-Reply-To: <87752@nixpkgs.nixlore.dev>
References: <87752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87752#issuecomment-762539058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress. This solves the issue of downloading the hakDependencies. Unfortunately they are not locked in any way, so we need to lock them at packaging-time (is that even a term?) by adding them to yarn.lock and yarn.nix. Since yarn2nix always runs yarn with `--ignore-scripts`, we can safely ignore the upstream reasoning for fetching them outside of yarn dependencies.

I'm now at the point where it tries to build seshat in the element-desktop derivation, but unfortunately they don't provide a Cargo lockfile. I'm working on resolving this problem upstream:
https://github.com/matrix-org/seshat/pull/79
```
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index 332563476d1..c73000234e4 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchFromGitHub
 , makeWrapper, makeDesktopItem, mkYarnPackage
 , electron, element-web
+, python
 }:
 # Notes for maintainers:
 # * versions of `element-web` and `element-desktop` should be kept in sync.
@@ -20,9 +21,31 @@ in mkYarnPackage rec {
   inherit version src;

   packageJSON = ./element-desktop-package.json;
+  yarnLock = ./element-desktop-yarndeps.lock;
   yarnNix = ./element-desktop-yarndeps.nix;

-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper python ];
+
+  postConfigure = ''
+    rm deps/element-desktop/node_modules
+    cp -R "$node_modules" deps/element-desktop
+    chmod -R u+w deps/element-desktop
+  '';
+
+  preBuild = ''
+    (
+      cd deps/element-desktop
+      mkdir -p .hak/matrix-seshat
+      ln -s $PWD/node_modules/matrix-seshat .hak/matrix-seshat/build
+      mkdir -p .hak/keytar
+      ln -s $PWD/node_modules/keytar .hak/keytar/build
+      node scripts/hak/index.js check
+      node scripts/hak/index.js build
+    )
+  '';

   installPhase = ''
     # resources
diff --git a/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh b/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh
index 69d0d3d7072..4638997fc9b 100755
--- a/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh
+++ b/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=../../../../../ -i bash -p wget yarn2nix
+#!nix-shell -I nixpkgs=../../../../../ -i bash -p curl wget yarn2nix

 set -euo pipefail

@@ -11,7 +11,28 @@ fi

 RIOT_WEB_SRC="https://raw.githubusercontent.com/vector-im/element-desktop/$1"

-wget "$RIOT_WEB_SRC/package.json" -O element-desktop-package.json
-wget "$RIOT_WEB_SRC/yarn.lock" -O element-desktop-yarndeps.lock
+# Here we deal with the so-called hakDependencies. They are not part of yarn.lock.
+# Upstream doesn't add them to the dependencies field, because they want to prevent
+# the install scripts to be run by npm/yarn. Fortunately, yarn2nix doesn't run
+# install scripts by default, so it's okay to add them to the dependencies for us.
+# For more information, read the description at
+# https://github.com/vector-im/element-desktop/tree/v1.7.17/scripts/hak
+
+TMPDIR="$(mktemp -d)"
+trap "rm -rf $TMPDIR;" EXIT
+
+pushd "$TMPDIR"
+
+curl "$RIOT_WEB_SRC/package.json" \
+       | jq '. + { dependencies: (.dependencies + .hakDependencies) }' \

```
