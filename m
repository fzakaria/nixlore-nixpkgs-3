From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] treewide: prepend, not append PATH-like variables in setup hooks
Date: Thu, 09 Nov 2017 01:20:35 +0000
Message-ID: <31414.patch.73980466c138@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414/commits/73980466c1383978bfbb2fe9fbc8ff46e4e82115
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous commit replaced `appendToSearchPath*` calls to this effect.
This one manually fixes up remaining more manual appends, including
using `prependToSearchPath*` instead of manual logic where possible.
---
 pkgs/applications/science/logic/coq/8.4.nix          |  6 ++----
 pkgs/applications/science/logic/coq/default.nix      |  6 ++----
 pkgs/build-support/bintools-wrapper/setup-hook.sh    | 10 ++++++----
 pkgs/build-support/cc-wrapper/setup-hook.sh          |  6 ++++--
 pkgs/build-support/emacs/setup-hook.sh               |  4 +---
 pkgs/build-support/gcc-wrapper-old/setup-hook.sh     | 12 ++++++------
 pkgs/build-support/setup-hooks/find-xml-catalogs.sh  |  4 ++--
 pkgs/build-support/setup-hooks/set-java-classpath.sh |  2 +-
 pkgs/data/icons/hicolor-icon-theme/setup-hook.sh     |  4 +---
 pkgs/desktops/gnustep/make/setup-hook.sh             |  2 +-
 pkgs/development/compilers/chicken/setup-hook.sh     |  7 +++----
 pkgs/development/compilers/go/setup-hook.sh          |  4 ++--
 .../development/interpreters/guile/setup-hook-2.0.sh |  8 ++++----
 .../development/interpreters/guile/setup-hook-2.2.sh |  8 ++++----
 pkgs/development/interpreters/guile/setup-hook.sh    |  2 +-
 pkgs/development/interpreters/python/setup-hook.sh   |  4 ++--
 pkgs/development/libraries/SDL/setup-hook.sh         |  8 +++-----
 pkgs/development/libraries/SDL2/setup-hook.sh        |  4 +---
 pkgs/development/libraries/grantlee/5/setup-hook.sh  |  4 ++--
 .../libraries/gstreamer/core/setup-hook.sh           |  5 +----
 .../gstreamer/legacy/gstreamer/setup-hook.sh         |  5 +----
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh        |  8 ++++----
 pkgs/development/libraries/slib/setup-hook.sh        | 10 +++++-----
 .../development/lisp-modules/clwrapper/setup-hook.sh |  4 ++--
 pkgs/development/tools/ocaml/findlib/default.nix     |  4 +---
 pkgs/tools/text/sgml/opensp/setup-hook.sh            |  2 +-
 pkgs/tools/typesetting/tex/tetex/setup-hook.sh       |  4 +---
 pkgs/tools/typesetting/tex/texlive/setup-hook.sh     |  4 +---
 28 files changed, 65 insertions(+), 86 deletions(-)

diff --git a/pkgs/applications/science/logic/coq/8.4.nix b/pkgs/applications/science/logic/coq/8.4.nix
index 1f7ef571eaf9..ad74ed23e75c 100644
--- a/pkgs/applications/science/logic/coq/8.4.nix
+++ b/pkgs/applications/science/logic/coq/8.4.nix
@@ -55,12 +55,10 @@ stdenv.mkDerivation {
 
   setupHook = writeText "setupHook.sh" ''
     addCoqPath () {
-      if test -d "''$1/lib/coq/${coq-version}/user-contrib"; then
-        export COQPATH="''${COQPATH}''${COQPATH:+:}''$1/lib/coq/${coq-version}/user-contrib/"
-      fi
+        prependToSearchPath COQPATH "''$1/lib/coq/${coq-version}/user-contrib"
     }
 
-    envHooks=(''${envHooks[@]} addCoqPath)
+    envHooks+=(addCoqPath)
   '';
 
   passthru = {
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 6ab98f30ae69..49b7b5ee91f3 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -104,12 +104,10 @@ self = stdenv.mkDerivation {
 
   setupHook = writeText "setupHook.sh" ''
     addCoqPath () {
-      if test -d "''$1/lib/coq/${coq-version}/user-contrib"; then
-        export COQPATH="''${COQPATH}''${COQPATH:+:}''$1/lib/coq/${coq-version}/user-contrib/"
-      fi
+        prependToSearchPath COQPATH "$1/lib/coq/${coq-version}/user-contrib/"
     }
 
-    envHooks=(''${envHooks[@]} addCoqPath)
+    envHooks+=(addCoqPath)
   '';
 
   preConfigure = ''
diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index f27fe5fa2801..095f6d590eef 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -11,12 +11,14 @@ bintoolsWrapper_addLDVars () {
             return 1 ;;
     esac
 
-    if [[ -d "$1/lib64" && ! -L "$1/lib64" ]]; then
-        export NIX_${role}LDFLAGS+=" -L$1/lib64"
+    if [[ -d "$1/lib" ]]; then
+        local var="NIX_${role}LDFLAGS"
+        export ${var}="-L$1/lib ${!var}"
     fi
 
-    if [[ -d "$1/lib" ]]; then
-        export NIX_${role}LDFLAGS+=" -L$1/lib"
+    if [[ -d "$1/lib64" && ! -L "$1/lib64" ]]; then
+        local var="NIX_${role}LDFLAGS"
+        export ${var}="-L$1/lib64 ${!var}"
     fi
 }
 
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 9bb0a77fb679..8030806eaebd 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -71,11 +71,13 @@ ccWrapper_addCVars () {
     esac
 
     if [[ -d "$1/include" ]]; then
-        export NIX_${role}CFLAGS_COMPILE+=" ${ccIncludeFlag:--isystem} $1/include"
+        local var="NIX_${role}CFLAGS_COMPILE"
+        export ${var}="${ccIncludeFlag:--isystem} $1/include ${!var}"
     fi
 
     if [[ -d "$1/Library/Frameworks" ]]; then
-        export NIX_${role}CFLAGS_COMPILE+=" -F$1/Library/Frameworks"
+        local var="NIX_${role}CFLAGS_COMPILE"
+        export ${var}="-F$1/Library/Frameworks ${!var}"
     fi
 }
 
diff --git a/pkgs/build-support/emacs/setup-hook.sh b/pkgs/build-support/emacs/setup-hook.sh
index defef45b55f5..79179fb0eca5 100644
--- a/pkgs/build-support/emacs/setup-hook.sh
+++ b/pkgs/build-support/emacs/setup-hook.sh
@@ -1,7 +1,5 @@
 addEmacsVars () {
-  if test -d $1/share/emacs/site-lisp; then
-      export EMACSLOADPATH="$1/share/emacs/site-lisp:$EMACSLOADPATH"
-  fi
+    prependToSearchPath EMACSLOADPATH "$1/share/emacs/site-lisp"
 }
 
 envHooks+=(addEmacsVars)
diff --git a/pkgs/build-support/gcc-wrapper-old/setup-hook.sh b/pkgs/build-support/gcc-wrapper-old/setup-hook.sh
index 63de8aa11e8c..377b3d6475e2 100644
--- a/pkgs/build-support/gcc-wrapper-old/setup-hook.sh
+++ b/pkgs/build-support/gcc-wrapper-old/setup-hook.sh
@@ -1,18 +1,18 @@
 addCVars () {
     if test -d $1/include; then
-        export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem $1/include"
+        export NIX_CFLAGS_COMPILE="-isystem $1/include $NIX_CFLAGS_COMPILE"
     fi
 
-    if test -d $1/lib64; then
-        export NIX_LDFLAGS="$NIX_LDFLAGS -L$1/lib64"
+    if test -d $1/lib; then
+        export NIX_LDFLAGS="-L$1/lib $NIX_LDFLAGS"
     fi
 
-    if test -d $1/lib; then
-        export NIX_LDFLAGS="$NIX_LDFLAGS -L$1/lib"
+    if test -d $1/lib64; then
+        export NIX_LDFLAGS="-L$1/lib64 $NIX_LDFLAGS"
     fi
 }
 
-envHooks=(${envHooks[@]} addCVars)
+envHooks+=(addCVars)
 
 # Note: these come *after* $out in the PATH (see setup.sh).
 
diff --git a/pkgs/build-support/setup-hooks/find-xml-catalogs.sh b/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
index b742d5a8ffd9..6bfa21e27dab 100644
--- a/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
+++ b/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
@@ -2,10 +2,10 @@ addXMLCatalogs () {
     local d i
     # ‘xml/dtd’ and ‘xml/xsl’ are deprecated. Catalogs should be
     # installed underneath ‘share/xml’.
-    for d in $1/share/xml $1/xml/dtd $1/xml/xsl; do
+    for d in $1/xml/dtd $1/xml/xsl $1/share/xml; do
         if [ -d $d ]; then
             for i in $(find $d -name catalog.xml); do
-                XML_CATALOG_FILES+=" $i"
+                XML_CATALOG_FILES="$i $XML_CATALOG_FILES"
             done
         fi
     done
diff --git a/pkgs/build-support/setup-hooks/set-java-classpath.sh b/pkgs/build-support/setup-hooks/set-java-classpath.sh
index 047da91bc97c..167c6611cf5d 100644
--- a/pkgs/build-support/setup-hooks/set-java-classpath.sh
+++ b/pkgs/build-support/setup-hooks/set-java-classpath.sh
@@ -6,7 +6,7 @@ export CLASSPATH
 addPkgToClassPath () {
     local jar
     for jar in $1/share/java/*.jar; do
-        export CLASSPATH=''${CLASSPATH}''${CLASSPATH:+:}''${jar}
+        export CLASSPATH="${jar}${CLASSPATH:+:}${CLASSPATH}"
     done
 }
 
diff --git a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
index efac77e54125..776df7df4661 100644
--- a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
+++ b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
@@ -1,11 +1,9 @@
 # Populate XDG_ICON_DIRS
 hicolorIconThemeHook() {
-
     # where to find icon themes
     if [ -d "$1/share/icons" ]; then
-      prependToSearchPath XDG_ICON_DIRS $1/share
+        prependToSearchPath XDG_ICON_DIRS $1/share
     fi
-	
 }
 
 envHooks+=(hicolorIconThemeHook)
diff --git a/pkgs/desktops/gnustep/make/setup-hook.sh b/pkgs/desktops/gnustep/make/setup-hook.sh
index e60f838b4a5f..4497c23023d5 100644
--- a/pkgs/desktops/gnustep/make/setup-hook.sh
+++ b/pkgs/desktops/gnustep/make/setup-hook.sh
@@ -74,4 +74,4 @@ addEnvVars() {
 	prependToSearchPath NIX_GNUSTEP_SYSTEM_DOC_INFO "$tmp"
     fi
 }
-envHooks=(${envHooks[@]} addEnvVars)
+envHooks+=(addEnvVars)
diff --git a/pkgs/development/compilers/chicken/setup-hook.sh b/pkgs/development/compilers/chicken/setup-hook.sh
index 75c6e51e718a..4f37d5b73b6b 100644
--- a/pkgs/development/compilers/chicken/setup-hook.sh
+++ b/pkgs/development/compilers/chicken/setup-hook.sh
@@ -1,7 +1,6 @@
 addChickenRepositoryPath() {
-    prependToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
-    # prependToSearchPathWithCustomDelimiter \; CHICKEN_INCLUDE_PATH "$1/share/"
-    export CHICKEN_INCLUDE_PATH="$1/share;$CHICKEN_INCLUDE_PATH"
+    prependToSearchPathWithCustomDelimiter ':' CHICKEN_REPOSITORY_EXTRA "$1/lib/chicken/8/"
+    prependToSearchPathWithCustomDelimiter ';' CHICKEN_INCLUDE_PATH "$1/share/"
 }
 
-envHooks=(${envHooks[@]} addChickenRepositoryPath)
+envHooks+=(addChickenRepositoryPath)
diff --git a/pkgs/development/compilers/go/setup-hook.sh b/pkgs/development/compilers/go/setup-hook.sh
index 67da221d799f..765979fb0d8f 100644
--- a/pkgs/development/compilers/go/setup-hook.sh
+++ b/pkgs/development/compilers/go/setup-hook.sh
@@ -1,5 +1,5 @@
 addToGoPath() {
-    prependToSearchPath GOPATH $1/share/go
+    prependToSearchPath GOPATH "$1/share/go"
 }
 
-envHooks=(${envHooks[@]} addToGoPath)
+envHooks+=(addToGoPath)
diff --git a/pkgs/development/interpreters/guile/setup-hook-2.0.sh b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
index fd1dc944ed44..ff12faee7feb 100644
--- a/pkgs/development/interpreters/guile/setup-hook-2.0.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
@@ -1,12 +1,12 @@
 addGuileLibPath () {
     if test -d "$1/share/guile/site/2.0"
     then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site/2.0"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site/2.0"
+        export GUILE_LOAD_PATH="$1/share/guile/site/2.0${GUILE_LOAD_PATH:+:}${GUILE_LOAD_PATH}"
+        export GUILE_LOAD_COMPILED_PATH="$1/share/guile/site/2.0${GUILE_LOAD_COMPILED_PATH:+:}${GUILE_LOAD_COMPILED_PATH}"
     elif test -d "$1/share/guile/site"
     then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
+        export GUILE_LOAD_PATH="$1/share/guile/site${GUILE_LOAD_PATH:+:}${GUILE_LOAD_PATH}"
+        export GUILE_LOAD_COMPILED_PATH="$1/share/guile/site${GUILE_LOAD_COMPILED_PATH:+:}${GUILE_LOAD_COMPILED_PATH}"
     fi
 }
 
diff --git a/pkgs/development/interpreters/guile/setup-hook-2.2.sh b/pkgs/development/interpreters/guile/setup-hook-2.2.sh
index 86c1e0d3e4a9..43dd14897930 100644
--- a/pkgs/development/interpreters/guile/setup-hook-2.2.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-2.2.sh
@@ -1,12 +1,12 @@
 addGuileLibPath () {
     if test -d "$1/share/guile/site/2.2"
     then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site/2.2"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site/2.2"
+        export GUILE_LOAD_PATH="$1/share/guile/site/2.2${GUILE_LOAD_PATH:+:}${GUILE_LOAD_PATH}"
+        export GUILE_LOAD_COMPILED_PATH="$1/share/guile/site/2.2${GUILE_LOAD_COMPILED_PATH:+:}${GUILE_LOAD_COMPILED_PATH}"
     elif test -d "$1/share/guile/site"
     then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
+        export GUILE_LOAD_PATH="$1/share/guile/site${GUILE_LOAD_PATH:+:}${GUILE_LOAD_PATH}"
+        export GUILE_LOAD_COMPILED_PATH="$1/share/guile/site${GUILE_LOAD_COMPILED_PATH:+:}${GUILE_LOAD_COMPILED_PATH}"
     fi
 }
 
diff --git a/pkgs/development/interpreters/guile/setup-hook.sh b/pkgs/development/interpreters/guile/setup-hook.sh
index c1d19e579ed5..010689f8883a 100644
--- a/pkgs/development/interpreters/guile/setup-hook.sh
+++ b/pkgs/development/interpreters/guile/setup-hook.sh
@@ -1,7 +1,7 @@
 addGuileLibPath () {
     if test -d "$1/share/guile/site"
     then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
+        export GUILE_LOAD_PATH="$1/share/guile/site${GUILE_LOAD_PATH:+:}${GUILE_LOAD_PATH}"
     fi
 }
 
diff --git a/pkgs/development/interpreters/python/setup-hook.sh b/pkgs/development/interpreters/python/setup-hook.sh
index 343e5773d2e7..d547737cac0f 100644
--- a/pkgs/development/interpreters/python/setup-hook.sh
+++ b/pkgs/development/interpreters/python/setup-hook.sh
@@ -6,8 +6,8 @@ toPythonPath() {
     local paths="$1"
     local result=
     for i in $paths; do
-        p="$i/@sitePackages@"
-        result="${result}${result:+:}$p"
+        p="$i/@sitePackages@":
+        result="${p}${result:+:}${result}"
     done
     echo $result
 }
diff --git a/pkgs/development/libraries/SDL/setup-hook.sh b/pkgs/development/libraries/SDL/setup-hook.sh
index 3696e743a07a..3f8d65ed2b48 100644
--- a/pkgs/development/libraries/SDL/setup-hook.sh
+++ b/pkgs/development/libraries/SDL/setup-hook.sh
@@ -1,11 +1,9 @@
 addSDLPath () {
-  if [ -e "$1/include/SDL" ]; then
-    export SDL_PATH="$SDL_PATH $1/include/SDL"
-  fi
+    prependToSearchPath SDL_PATH "1/include/SDL"
 }
 
 if test -n "$crossConfig"; then
-  crossEnvHooks+=(addSDLPath)
+    crossEnvHooks+=(addSDLPath)
 else
-  envHooks+=(addSDLPath)
+    envHooks+=(addSDLPath)
 fi
diff --git a/pkgs/development/libraries/SDL2/setup-hook.sh b/pkgs/development/libraries/SDL2/setup-hook.sh
index 5a26440f37b3..2c4d69770178 100644
--- a/pkgs/development/libraries/SDL2/setup-hook.sh
+++ b/pkgs/development/libraries/SDL2/setup-hook.sh
@@ -1,7 +1,5 @@
 addSDL2Path () {
-  if [ -e "$1/include/SDL2" ]; then
-    export SDL2_PATH="$SDL2_PATH $1/include/SDL2"
-  fi
+  prependToSearchPath SDL2_PATH "$1/include/SDL2"
 }
 
 if test -n "$crossConfig"; then
diff --git a/pkgs/development/libraries/grantlee/5/setup-hook.sh b/pkgs/development/libraries/grantlee/5/setup-hook.sh
index aaa64868dc94..3e2e0fcc1de3 100644
--- a/pkgs/development/libraries/grantlee/5/setup-hook.sh
+++ b/pkgs/development/libraries/grantlee/5/setup-hook.sh
@@ -6,8 +6,8 @@ providesGrantleeRuntime() {
 
 _grantleeEnvHook() {
     if providesGrantleeRuntime "$1"; then
-        propagatedBuildInputs+=" $1"
-        propagatedUserEnvPkgs+=" $1"
+        propagatedBuildInputs="$1 $propagatedBuildInputs"
+        propagatedUserEnvPkgs="$1 $propagatedUserEnvPkgs"
     fi
 }
 if [ "$crossEnv" ]; then
diff --git a/pkgs/development/libraries/gstreamer/core/setup-hook.sh b/pkgs/development/libraries/gstreamer/core/setup-hook.sh
index 3dd7812ece6d..f0eecc3b91e0 100644
--- a/pkgs/development/libraries/gstreamer/core/setup-hook.sh
+++ b/pkgs/development/libraries/gstreamer/core/setup-hook.sh
@@ -1,8 +1,5 @@
 addGstreamer1LibPath () {
-    if test -d "$1/lib/gstreamer-1.0"
-    then
-        export GST_PLUGIN_SYSTEM_PATH_1_0="${GST_PLUGIN_SYSTEM_PATH_1_0}${GST_PLUGIN_SYSTEM_PATH_1_0:+:}$1/lib/gstreamer-1.0"
-    fi
+    prependToSearchPathWithCustomDelimiter ' ' GST_PLUGIN_SYSTEM_PATH_1_0 "$1/lib/gstreamer-1.0"
 }
 
 envHooks+=(addGstreamer1LibPath)
diff --git a/pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh b/pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh
index e89aeda5bc1c..b4dcb8b9494d 100644
--- a/pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh
+++ b/pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh
@@ -1,8 +1,5 @@
 addGstreamerLibPath () {
-    if test -d "$1/lib/gstreamer-0.10"
-    then
-        export GST_PLUGIN_SYSTEM_PATH="${GST_PLUGIN_SYSTEM_PATH}${GST_PLUGIN_SYSTEM_PATH:+:}$1/lib/gstreamer-0.10"
-    fi
+    prependToSearchPathWithCustomDelimiter GST_PLUGIN_SYSTEM_PATH "$1/lib/gstreamer-0.10"
 }
 
 envHooks+=(addGstreamerLibPath)
diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 8ec7eeda8aee..8b9ef0199e98 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -22,8 +22,8 @@ export QMAKEMODULES
 
 addToQMAKEPATH() {
     if [ -d "$1/mkspecs" ]; then
-        QMAKEMODULES="${QMAKEMODULES}${QMAKEMODULES:+:}/mkspecs"
-        QMAKEPATH="${QMAKEPATH}${QMAKEPATH:+:}$1"
+        QMAKEMODULES="/mkspecs${QMAKEMODULES:+:}${QMAKEMODULES}"
+        QMAKEPATH="${1}${QMAKEPATH:+:}${QMAKEPATH}"
     fi
 }
 
@@ -37,9 +37,9 @@ qtEnvHook() {
     addToQMAKEPATH "$1"
     if providesQtRuntime "$1"; then
         if [ "z${!outputBin}" != "z${!outputDev}" ]; then
-            propagatedBuildInputs+=" $1"
+            propagatedBuildInputs="$1 $propagatedBuildInputs"
         fi
-        propagatedUserEnvPkgs+=" $1"
+        propagatedUserEnvPkgs="$1 $propagatedUserEnvPkgs"
     fi
 }
 if [ "$crossConfig" ]; then
diff --git a/pkgs/development/libraries/slib/setup-hook.sh b/pkgs/development/libraries/slib/setup-hook.sh
index 62b72d6dc0ab..14561a24bf49 100644
--- a/pkgs/development/libraries/slib/setup-hook.sh
+++ b/pkgs/development/libraries/slib/setup-hook.sh
@@ -1,12 +1,12 @@
 addSlibPath () {
     if test -f "$1/lib/slib/slibcat"
     then
-	export SCHEME_LIBRARY_PATH="$1/lib/slib/"
-	echo "SLIB found in \`$1'; setting \$SCHEME_LIBRARY_PATH to \`$SCHEME_LIBRARY_PATH'"
+	    export SCHEME_LIBRARY_PATH="$1/lib/slib/"
+	    echo "SLIB found in \`$1'; setting \$SCHEME_LIBRARY_PATH to \`$SCHEME_LIBRARY_PATH'"
 
-	# This is needed so that `(load-from-path "slib/guile.init")' works.
-	export GUILE_LOAD_PATH="$1/lib:$GUILE_LOAD_PATH"
-	echo "SLIB: setting \$GUILE_LOAD_PATH to \`$GUILE_LOAD_PATH'"
+	    # This is needed so that `(load-from-path "slib/guile.init")' works.
+	    export GUILE_LOAD_PATH="$1/lib${GUILE_LOAD_PATH:+:}${GUILE_LOAD_PATH}"
+	    echo "SLIB: prending \$GUILE_LOAD_PATH with \`$GUILE_LOAD_PATH'"
     fi
 }
 
diff --git a/pkgs/development/lisp-modules/clwrapper/setup-hook.sh b/pkgs/development/lisp-modules/clwrapper/setup-hook.sh
index 7ac8c70d59f8..3fb72036df61 100644
--- a/pkgs/development/lisp-modules/clwrapper/setup-hook.sh
+++ b/pkgs/development/lisp-modules/clwrapper/setup-hook.sh
@@ -1,6 +1,6 @@
 NIX_LISP_ASDF="@out@"
 
-CL_SOURCE_REGISTRY="${CL_SOURCE_REGISTRY:+$CL_SOURCE_REGISTRY:}@out@/lib/common-lisp/asdf/"
+CL_SOURCE_REGISTRY="@out@/lib/common-lisp/asdf/${CL_SOURCE_REGISTRY:+:}${CL_SOURCE_REGISTRY}"
 
 addASDFPaths () {
     for j in "$1"/lib/common-lisp-settings/*-path-config.sh; do
@@ -25,7 +25,7 @@ setLisp () {
 
 collectNixLispLDLP () {
      if echo "$1/lib"/lib*.so* | grep . > /dev/null; then
-	 export NIX_LISP_LD_LIBRARY_PATH="$NIX_LISP_LD_LIBRARY_PATH${NIX_LISP_LD_LIBRARY_PATH:+:}$1/lib"
+	 export NIX_LISP_LD_LIBRARY_PATH="$1/lib${NIX_LISP_LD_LIBRARY_PATH:+:}${NIX_LISP_LD_LIBRARY_PATH}"
      fi
 }
 
diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index 846546ae7699..6b0d0b9f461c 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -31,9 +31,7 @@ stdenv.mkDerivation rec {
 
   setupHook = writeText "setupHook.sh" ''
     addOCamlPath () {
-        if test -d "''$1/lib/ocaml/${ocaml.version}/site-lib"; then
-            export OCAMLPATH="''${OCAMLPATH}''${OCAMLPATH:+:}''$1/lib/ocaml/${ocaml.version}/site-lib/"
-        fi
+        prependToSearchPath OCAMLPATH "$1/lib/ocaml/${ocaml.version}/site-lib"
         export OCAMLFIND_DESTDIR="''$out/lib/ocaml/${ocaml.version}/site-lib/"
         if test -n "$createFindlibDestdir"; then
           mkdir -p $OCAMLFIND_DESTDIR
diff --git a/pkgs/tools/text/sgml/opensp/setup-hook.sh b/pkgs/tools/text/sgml/opensp/setup-hook.sh
index 52da517a8cbe..851334772789 100644
--- a/pkgs/tools/text/sgml/opensp/setup-hook.sh
+++ b/pkgs/tools/text/sgml/opensp/setup-hook.sh
@@ -1,7 +1,7 @@
 addSGMLCatalogs () {
       if test -d $1/sgml/dtd; then
           for i in $(find $1/sgml/dtd -name docbook.cat); do
-              export SGML_CATALOG_FILES="${SGML_CATALOG_FILES:+:}$i"
+              export SGML_CATALOG_FILES="$i${SGML_CATALOG_FILES:+:}${SGML_CATALOG_FILES}"
           done
       fi
 }
diff --git a/pkgs/tools/typesetting/tex/tetex/setup-hook.sh b/pkgs/tools/typesetting/tex/tetex/setup-hook.sh
index 9c5424e881e3..8db9c8fb81b3 100644
--- a/pkgs/tools/typesetting/tex/tetex/setup-hook.sh
+++ b/pkgs/tools/typesetting/tex/tetex/setup-hook.sh
@@ -1,7 +1,5 @@
 addTeXMFPath () {
-    if test -d "$1/share/texmf-nix"; then
-        export TEXINPUTS="${TEXINPUTS}${TEXINPUTS:+:}$1/share/texmf-nix//:"
-    fi
+    prependToSearchPath TEXINPUTS "$1/share/texmf-nix/"
 }
 
 envHooks+=(addTeXMFPath)
diff --git a/pkgs/tools/typesetting/tex/texlive/setup-hook.sh b/pkgs/tools/typesetting/tex/texlive/setup-hook.sh
index 9c5424e881e3..22f74c34494c 100644
--- a/pkgs/tools/typesetting/tex/texlive/setup-hook.sh
+++ b/pkgs/tools/typesetting/tex/texlive/setup-hook.sh
@@ -1,7 +1,5 @@
 addTeXMFPath () {
-    if test -d "$1/share/texmf-nix"; then
-        export TEXINPUTS="${TEXINPUTS}${TEXINPUTS:+:}$1/share/texmf-nix//:"
-    fi
+    prependToSearchPath TEXINPUTS "$1/share/texmf-nix"
 }
 
 envHooks+=(addTeXMFPath)
