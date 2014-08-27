From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] More robust configure scripts shell path patching.
Date: Wed, 27 Aug 2014 14:48:46 +0000
Message-ID: <3816.patch.3b0b62bc96ed@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/3b0b62bc96ed7d926cb2b688ff161515c4491310
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 1dac50e10d9a..43536bbf6b7e 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -588,14 +588,8 @@ configurePhase() {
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
