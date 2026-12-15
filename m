From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: simpilfy update script
Date: Tue, 15 Dec 2026 08:45:15 +0000
Message-ID: <602691.patch.c9fb0111fac2@nixpkgs.nixlore.dev>
In-Reply-To: <602691@nixpkgs.nixlore.dev>
References: <602691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602691/commits/c9fb0111fac280f5747de0342787d4a35c2295a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 94bd14b7640b4dff5836ed910b3906ec3c73d7a1)
---
 pkgs/by-name/do/dokieli/package.nix   | 21 ++------------------
 pkgs/by-name/do/dokieli/updateDeps.sh | 28 ---------------------------
 2 files changed, 2 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/do/dokieli/updateDeps.sh

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 4ba883a4fc15..7bf3cc1b8d97 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -1,16 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  unstableGitUpdater,
   makeWrapper,
-  writeShellApplication,
-  _experimental-update-script-combinators,
-  nix,
   serve,
   stdenv,
   xsel,
   yarn-berry_4,
   bashNonInteractive,
+  nix-update-script,
 }:
 let
   yarn-berry = yarn-berry_4;
@@ -79,21 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       --chdir $out
   '';
 
-  passthru = {
-    updateScriptSrc = unstableGitUpdater { };
-    updateScriptDeps = writeShellApplication {
-      name = "update-dokieli-berry-deps";
-      runtimeInputs = [
-        nix
-        yarn-berry.yarn-berry-fetcher
-      ];
-      text = lib.strings.readFile ./updateDeps.sh;
-    };
-    updateScript = _experimental-update-script-combinators.sequence [
-      finalAttrs.passthru.updateScriptSrc
-      (lib.getExe finalAttrs.passthru.updateScriptDeps)
-    ];
-  };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Clientside editor for decentralised article publishing, annotations and social interactions";
diff --git a/pkgs/by-name/do/dokieli/updateDeps.sh b/pkgs/by-name/do/dokieli/updateDeps.sh
deleted file mode 100644
index a62459a058ff..000000000000
--- a/pkgs/by-name/do/dokieli/updateDeps.sh
+++ /dev/null
@@ -1,28 +0,0 @@
-#!usr/bin/env bash
-
-export UPDATE_NIX_ATTR_PATH="${UPDATE_NIX_ATTR_PATH:-dokieli}"
-
-oldversion="${UPDATE_NIX_OLD_VERSION-}"
-newversion="$(nix-instantiate . --eval --strict -A "$UPDATE_NIX_ATTR_PATH.version" | cut -d'"' -f2)"
-
-if [ "$oldversion" == "$newversion" ]; then
-  echo "No new version."
-  exit 0
-fi
-
-workdir="$(mktemp -d)"
-
-# File to replace stuff in
-fname="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" $UPDATE_NIX_ATTR_PATH).file" | cut -d'"' -f2)"
-
-oldhash="$(nix-instantiate . --eval --strict -A "$UPDATE_NIX_ATTR_PATH.offlineCache.outputHash" | cut -d'"' -f2)"
-
-newsource="$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)"
-
-yarn-berry-fetcher missing-hashes "$newsource"/yarn.lock > "$workdir"/missing-hashes.json
-newhash="$(yarn-berry-fetcher prefetch "$newsource"/yarn.lock "$workdir"/missing-hashes.json)"
-
-sed -i "$fname" \
-  -e "s|$oldhash|$newhash|g"
-
-mv "$workdir"/missing-hashes.json "$(dirname "$fname")"/missing-hashes.json
