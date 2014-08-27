From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] Find scripts to shebang patch from the build root. Return true when no files are found.
Date: Wed, 27 Aug 2014 14:48:50 +0000
Message-ID: <3816.patch.152344c19aa1@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/152344c19aa1f8839fc3360eef826d803901a2f8
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to build a package that has no
configure or libtool scripts, sed will exit with
error 'no input files found'. Return true instead.
---
 pkgs/stdenv/generic/setup.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 43536bbf6b7e..81bf2bde7ac3 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -589,7 +589,8 @@ configurePhase() {
     fi
 
     # Patch all configure and libtool* scripts to guarantee that Bash is used.
-    find . -perm -u+x -type f \( -iname libtool\* -or -iname configure \) |xargs sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g"
+    find $NIX_BUILD_TOP -perm -u+x -type f \( -iname libtool\* -or -iname configure \) \
+      |xargs sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g" || true
 
     if [ -z "$dontFixLibtool" ]; then
         find . -iname "ltmain.sh" | while read i; do
