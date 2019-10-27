From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] qt5.qtbase: fix for structured attrs
Date: Sun, 27 Oct 2019 10:49:31 +0000
Message-ID: <72074.patch.c9038c050fb3@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/c9038c050fb305be64778d9b03c1c6fc57289dec
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/hooks/move-qt-dev-tools.sh |  8 +++---
 .../libraries/qt-5/hooks/qmake-hook.sh        |  2 +-
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh |  2 +-
 .../libraries/qt-5/hooks/wrap-qt-apps-hook.sh |  2 +-
 .../libraries/qt-5/modules/qtbase.nix         | 28 +++++++++----------
 5 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh b/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh
index 85489c85105b..a8d653232a1b 100644
--- a/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh
+++ b/pkgs/development/libraries/qt-5/hooks/move-qt-dev-tools.sh
@@ -10,14 +10,14 @@ updateToolPath() {
 }
 
 moveQtDevTools() {
-    if [ -n "$devTools" ]; then
-        for tool in $devTools; do
+    if [[ -n ${devTools[@]+"${devTools[@]}"} ]]; then
+        for tool in "${devTools[@]}"; do
             moveToOutput "$tool" "${!outputDev}"
         done
 
         if [ -d "${!outputDev}/mkspecs" ]; then
             find "${!outputDev}/mkspecs" -name '*.pr?' | while read pr_; do
-                for tool in $devTools; do
+                for tool in "${devTools[@]}"; do
                     updateToolPath "$tool" "$pr_"
                 done
             done
@@ -25,7 +25,7 @@ moveQtDevTools() {
 
         if [ -d "${!outputDev}/lib/cmake" ]; then
             find "${!outputDev}/lib/cmake" -name '*.cmake' | while read cmake; do
-                for tool in $devTools; do
+                for tool in "${devTools[@]}"; do
                     updateToolPath "$tool" "$cmake"
                 done
             done
diff --git a/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh b/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
index 7f6ddb76ad57..069b1244883d 100644
--- a/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
@@ -1,6 +1,6 @@
 . @fix_qmake_libtool@
 
-qmakeFlags=( ${qmakeFlags-} )
+qmakeFlags=${qmakeFlags[@]+"${qmakeFlags[@]}"}
 
 qmakePrePhase() {
     qmakeFlags=( \
diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 9f2a9f06f1ab..4e67e77394f9 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -37,7 +37,7 @@ envBuildHostHooks+=(qmakePathHook)
 qtEnvHostTargetHook() {
     if providesQtRuntime "$1" && [ "z${!outputBin}" != "z${!outputDev}" ]
     then
-        propagatedBuildInputs+=" $1"
+        propagatedBuildInputs+=("$1")
     fi
 }
 envHostTargetHooks+=(qtEnvHostTargetHook)
diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
index 7356c8ee3560..addb4f2bea48 100644
--- a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
@@ -1,5 +1,5 @@
 # Inherit arguments given in mkDerivation
-qtWrapperArgs=( ${qtWrapperArgs-} )
+qtWrapperArgs=(${qtWrapperArgs[@]+"${qtWrapperArgs[@]}"})
 
 qtHostPathSeen=()
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index d5c0340f8be7..c131f21cd8b2 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -210,14 +210,14 @@ stdenv.mkDerivation {
   # PostgreSQL autodetection fails sporadically because Qt omits the "-lpq" flag
   # if dependency paths contain the string "pq", which can occur in the hash.
   # To prevent these failures, we need to override PostgreSQL detection.
-  PSQL_LIBS = lib.optionalString (postgresql != null) "-L${postgresql.lib}/lib -lpq";
+  env.PSQL_LIBS = lib.optionalString (postgresql != null) "-L${postgresql.lib}/lib -lpq";
 
   # TODO Remove obsolete and useless flags once the build will be totally mastered
   configureFlags =
     [
-      "-plugindir $(out)/$(qtPluginPrefix)"
-      "-qmldir $(out)/$(qtQmlPrefix)"
-      "-docdir $(out)/$(qtDocPrefix)"
+      "-plugindir" "$(out)/$(qtPluginPrefix)"
+      "-qmldir" "$(out)/$(qtQmlPrefix)"
+      "-docdir" "$(out)/$(qtDocPrefix)"
 
       "-verbose"
       "-confirm-license"
@@ -233,7 +233,7 @@ stdenv.mkDerivation {
 
       "-gui"
       "-widgets"
-      "-opengl desktop"
+      "-opengl" "desktop"
       "-icu"
       "-L" "${icu.out}/lib"
       "-I" "${icu.dev}/include"
@@ -286,13 +286,13 @@ stdenv.mkDerivation {
       "-L" "${openssl.out}/lib"
       "-I" "${openssl.dev}/include"
       "-system-sqlite"
-      ''-${if libmysqlclient != null then "plugin" else "no"}-sql-mysql''
-      ''-${if postgresql != null then "plugin" else "no"}-sql-psql''
+      "-${if libmysqlclient != null then "plugin" else "no"}-sql-mysql"
+      "-${if postgresql != null then "plugin" else "no"}-sql-psql"
 
-      "-make libs"
-      "-make tools"
-      ''-${lib.optionalString (!buildExamples) "no"}make examples''
-      ''-${lib.optionalString (!buildTests) "no"}make tests''
+      "-make" "libs"
+      "-make" "tools"
+      "-${lib.optionalString (!buildExamples) "no"}make" "examples"
+      "-${lib.optionalString (!buildTests) "no"}make" "tests"
       "-v"
     ]
 
@@ -300,7 +300,7 @@ stdenv.mkDerivation {
       if stdenv.isDarwin
       then
         [
-          "-platform macx-clang"
+          "-platform" "macx-clang"
           "-no-fontconfig"
           "-qt-freetype"
           "-qt-libpng"
@@ -312,7 +312,7 @@ stdenv.mkDerivation {
 
           "-system-xcb"
           "-xcb"
-          "-qpa xcb"
+          "-qpa" "xcb"
           "-L" "${libX11.out}/lib"
           "-I" "${libX11.out}/include"
           "-L" "${libXext.out}/lib"
@@ -322,7 +322,7 @@ stdenv.mkDerivation {
 
           "-libinput"
 
-          ''-${lib.optionalString (cups == null) "no-"}cups''
+          "-${lib.optionalString (cups == null) "no-"}cups"
           "-dbus-linked"
           "-glib"
           "-system-libjpeg"
