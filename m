From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] More robust configure scripts shell path patching.
Date: Thu, 03 Apr 2014 17:17:21 +0000
Message-ID: <2117.patch.5ba944ed3992@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/5ba944ed399265fb5d24bd0481452499b52b1c90
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 1407b792624b..5f8b3ad8e705 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -571,14 +571,8 @@ configurePhase() {
         fi
     fi
 
-    # Patch /bin/sh to guarantee that Bash is used.
-    if [ -x "$configureScript" ]; then
-       sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g" "$configureScript"
-    fi
-
-    if [ -x libtool ]; then
-       sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g" libtool*
-    fi
+    # Patch all configure and libtool* scripts to guarantee that Bash is used.
+    find . -perm -u+x -type f \( -iname libtool\* -or -iname configure \) |xargs sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g"
 
     if [ -z "$dontFixLibtool" ]; then
         find . -iname "ltmain.sh" | while read i; do
@@ -606,7 +600,7 @@ configurePhase() {
     fi
 
     echo "configure flags: $configureFlags ${configureFlagsArray[@]}"
-    $configureScript $configureFlags "${configureFlagsArray[@]}"
+    CONFIG_SHELL="$SHELL" $configureScript $configureFlags "${configureFlagsArray[@]}"
 
     runHook postConfigure
 }
