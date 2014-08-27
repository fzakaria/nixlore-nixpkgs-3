From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] Pre-configure replace #!/bin/sh with known path to Bash.
Date: Wed, 27 Aug 2014 14:48:42 +0000
Message-ID: <3816.patch.9325f0dc7334@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/9325f0dc7334cb1692d224030d96f91c39d7e61e
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Illumos/Solaris, the default shell for /bin/sh
is KSH. Unfortunately most configure and libtool
scripts are incompatible with this shell
(syntax errors, unknown commands like print, ...).

Also tail seems to be picky about the space after
-c when compiled by Nix on Illumos (no idea why).
---
 pkgs/development/tools/parsing/bison/3.x.nix |  7 -------
 pkgs/stdenv/generic/setup.sh                 | 13 +++++++++++--
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/parsing/bison/3.x.nix b/pkgs/development/tools/parsing/bison/3.x.nix
index 1e3b44ccb921..5947f85343c4 100644
--- a/pkgs/development/tools/parsing/bison/3.x.nix
+++ b/pkgs/development/tools/parsing/bison/3.x.nix
@@ -11,13 +11,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ m4 perl ];
   propagatedBuildInputs = [ m4 ];
 
-  # Not every system (looking at you SmartOS) has /bin/sh implemented by Bash
-  preBuild = stdenv.lib.optionalString doCheck ''
-    sed -i -e "s|/bin/sh|$SHELL|g" examples/{test,*/*.test}
-  '';
-
-  doCheck = flex != null;
-
   meta = {
     homepage = "http://www.gnu.org/software/bison/";
     description = "GNU Bison, a Yacc-compatible parser generator";
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index c3b9033b49a6..1dac50e10d9a 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -588,6 +588,15 @@ configurePhase() {
         fi
     fi
 
+    # Patch /bin/sh to guarantee that Bash is used.
+    if [ -x "$configureScript" ]; then
+       sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g" "$configureScript"
+    fi
+
+    if [ -x libtool ]; then
+       sed -i -e "s|#! /bin/sh|#! $SHELL|g" -e "s|#!/bin/sh|#!$SHELL|g" libtool*
+    fi
+
     if [ -z "$dontFixLibtool" ]; then
         find . -iname "ltmain.sh" | while read i; do
             echo "fixing libtool script $i"
@@ -685,12 +694,12 @@ patchShebangs() {
     local newInterpreterLine
 
     find "$dir" -type f -perm +0100 | while read f; do
-        if [ "$(head -1 "$f" | head -c +2)" != '#!' ]; then
+        if [ "$(head -1 "$f" | head -c+2)" != '#!' ]; then
             # missing shebang => not a script
             continue
         fi
 
-        oldInterpreterLine=$(head -1 "$f" | tail -c +3)
+        oldInterpreterLine=$(head -1 "$f" | tail -c+3)
         read -r oldPath arg0 args <<< "$oldInterpreterLine"
 
         if $(echo "$oldPath" | grep -q "/bin/env$"); then
