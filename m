From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] common-updater: support for github updates
Date: Mon, 13 Nov 2017 21:07:40 +0000
Message-ID: <31627.patch.9a12f24f57ba@nixpkgs.nixlore.dev>
In-Reply-To: <31627@nixpkgs.nixlore.dev>
References: <31627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31627/commits/9a12f24f57bade86c8b591b2f02c9c43d6a15159
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/scripts.nix                |  4 ++--
 .../scripts/update-source-version              | 18 ++++++++++++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/common-updater/scripts.nix b/pkgs/common-updater/scripts.nix
index b260c67ca7c6..a9d2102fe7cb 100644
--- a/pkgs/common-updater/scripts.nix
+++ b/pkgs/common-updater/scripts.nix
@@ -1,4 +1,4 @@
-{ stdenv, makeWrapper, coreutils, gawk, gnused, diffutils, nix }:
+{ stdenv, makeWrapper, coreutils, gawk, gnused, diffutils, nix, curl, jq }:
 
 stdenv.mkDerivation {
   name = "common-updater-scripts";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
     cp ${./scripts}/* $out/bin
 
     for f in $out/bin/*; do
-      wrapProgram $f --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils gawk gnused nix diffutils ]}
+      wrapProgram $f --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils gawk gnused nix diffutils curl jq ]}
     done
   '';
 }
diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index 914e8c168ceb..386655c2af59 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -1,12 +1,12 @@
 #!/usr/bin/env bash
-set -e
+set -e -o pipefail
 
 die() {
     echo "$0: error: $1" >&2
     exit 1
 }
 
-# Usage: update-source-hash <attr> <version> [<new-source-hash>]
+# Usage: update-source-hash <attr> [<version>] [<new-source-hash>]
 attr=$1
 newVersion=$2
 newHash=$3
@@ -34,6 +34,20 @@ if [ -z "$drvName" -o -z "$oldVersion" ]; then
     die "Couldn't evaluate name and version from '$attr.name'!"
 fi
 
+if [ -z "$newVersion" ]; then
+   # works for fetchFromGitHub & fetchgit
+   url=$(nix-instantiate --eval --strict --expr "with import ./. {}; if $attr ? src.meta.homepage then $attr.src.meta.homepage else $attr.src.url")
+   if [[ -z "$url" ]] || ! [[ "$url" =~ \"https://github.com/([^\)]+)/([^\)/]+)\" ]]; then
+       die "we can only automatically check for new versions for github-based projects, got '$url'"
+   fi
+   owner=${BASH_REMATCH[1]}
+   repo=${BASH_REMATCH[2]%.git}
+   newVersion=$(curl -s "https://api.github.com/repos/${owner}/${repo}/tags" | jq -r '.[0]?.name | gsub("^v"; "")')
+   if [[ $newVersion == "" ]]; then
+       die "no tags found for $url"
+   fi
+fi
+
 if [ "$oldVersion" = "$newVersion" ]; then
     echo "$0: New version same as old version, nothing to do." >&2
     exit 0
