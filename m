From: "butterflya" <rtdvrs+butterflya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Clean debian-patches.sh
Date: Sat, 11 Mar 2017 16:46:16 +0000
Message-ID: <23759.patch.7b11748be986@nixpkgs.nixlore.dev>
In-Reply-To: <23759@nixpkgs.nixlore.dev>
References: <23759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23759/commits/7b11748be98600b2e64976402f259688462e7d72
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set correct interpreter, fix quoting
---
 maintainers/scripts/debian-patches.sh | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/maintainers/scripts/debian-patches.sh b/maintainers/scripts/debian-patches.sh
index 78678473a49f..fac22b9e7f1d 100755
--- a/maintainers/scripts/debian-patches.sh
+++ b/maintainers/scripts/debian-patches.sh
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/usr/bin/env bash
 
 # Download patches from debian project
 # Usage $0 debian-patches.txt debian-patches.nix
@@ -6,12 +6,12 @@
 
 DEB_URL=http://patch-tracker.debian.org/patch/series/dl
 declare -a deb_patches
-mapfile -t deb_patches < $1
+mapfile -t deb_patches < "$1"
 
-prefix="${DEB_URL}/${deb_patches[0]}"
+prefix=${DEB_URL}/${deb_patches[0]}
 
-if [[ -n "$2" ]]; then
-    exec 1> $2
+if [ -n "$2" ]; then
+    exec 1> "$2"
 fi
 
 cat <<EOF
@@ -22,11 +22,11 @@ in
 [
 EOF
 for ((i=1;i < ${#deb_patches[@]}; ++i)); do
-    url="${prefix}/${deb_patches[$i]}"
-    sha256=$(nix-prefetch-url $url)
-    echo "  {"
+    url=${prefix}/${deb_patches[$i]}
+    sha256=$(nix-prefetch-url $url) &&
+    echo '  {'
     echo "    url = \"\${prefix}/${deb_patches[$i]}\";"
     echo "    sha256 = \"$sha256\";"
-    echo "  }"
+    echo '  }'
 done
-echo "]"
+echo ']'
