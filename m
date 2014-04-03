From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] Pre-configure replace #!/bin/sh with known path to Bash.
Date: Thu, 03 Apr 2014 17:17:16 +0000
Message-ID: <2117.patch.475f18957aeb@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/475f18957aebdccd6206993d860559dab7090fff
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
index 1b20796db51c..284223905f64 100644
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
index 4740c6386339..1407b792624b 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -571,6 +571,15 @@ configurePhase() {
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
@@ -668,12 +677,12 @@ patchShebangs() {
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
