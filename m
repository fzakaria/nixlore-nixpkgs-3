From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] Find scripts to shebang patch from the build root. Return true when no files are found.
Date: Thu, 03 Apr 2014 17:17:26 +0000
Message-ID: <2117.patch.fee3bdaef4a9@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/fee3bdaef4a97de88acfbb96ed3943473587acdc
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
index 5f8b3ad8e705..7844135fa3b7 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -572,7 +572,8 @@ configurePhase() {
     fi
 
     # Patch all configure and libtool* scripts to guarantee that Bash is used.
-    find . -perm -u+x -type f \( -iname libtool\* -or -iname configure \) |xargs sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g"
+    find $NIX_BUILD_TOP -perm -u+x -type f \( -iname libtool\* -or -iname configure \) \
+      |xargs sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g" || true
 
     if [ -z "$dontFixLibtool" ]; then
         find . -iname "ltmain.sh" | while read i; do
