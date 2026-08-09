From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] qt6: find each module's Qt6*Tools CMake packages through a setup hook
Date: Sun, 09 Aug 2026 12:12:25 +0000
Message-ID: <550761.patch.93de845f2573@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/93de845f2573b1d19c77bd09c356e38f55f9b040
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt installs the CMake package of a module's build tools (qmlcachegen,
qsb, lupdate, ...) next to that module, and looks for all of them below a
single QT_HOST_PATH.  Nixpkgs installs every module into a prefix of its
own, so a cross build has to be pointed at each Qt6*Tools package
individually.  So far that meant repeating -DQt6<X>Tools_DIR in every
dependent, which every Qt application outside of this tree would have had
to do as well.

qtModule now keeps a table of the tool packages a module installs and
ships a setup hook with it, so that a module tells everything built
against it where its runnable tools are: the packages of its build
platform counterpart when it was cross compiled, and its own when it is
in nativeBuildInputs.  A module's own build cannot be served by the hook,
not being a dependent of itself, so the same flags are generated on its
command line from that same table, bar those the module already points
somewhere itself, as qttools does for tools that depend on withClang.
qtbase announces Qt6WaylandScannerTools the same way, that being the one
tool package of its own that QT_HOST_PATH does not cover.

Only packages of runnable tools belong in the table: a module's library
packages, such as Qt6ShaderTools or Qt6UiTools, must keep coming from the
module built for the host platform.

This also removes the flags that predate this branch, among them
-DQt6ShaderToolsTools_DIR pointing at lib/cmake/Qt6ShaderTools.

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 .../qt-6/hooks/qt-cmake-tools-hook.sh         | 32 ++++++++++
 .../libraries/qt-6/hooks/qtbase-setup-hook.sh | 12 ++++
 .../libraries/qt-6/modules/qtbase/default.nix |  4 ++
 .../qt-6/modules/qtdeclarative/default.nix    |  5 --
 .../qt-6/modules/qtmultimedia/default.nix     |  2 -
 .../qt-6/modules/qtquickeffectmaker.nix       |  8 ---
 .../libraries/qt-6/modules/qtshadertools.nix  |  7 ---
 .../libraries/qt-6/modules/qtwayland.nix      |  6 --
 pkgs/development/libraries/qt-6/qtModule.nix  | 59 +++++++++++++++++++
 9 files changed, 107 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/hooks/qt-cmake-tools-hook.sh

diff --git a/pkgs/development/libraries/qt-6/hooks/qt-cmake-tools-hook.sh b/pkgs/development/libraries/qt-6/hooks/qt-cmake-tools-hook.sh
new file mode 100644
index 000000000000..0e6fddeb9693
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/hooks/qt-cmake-tools-hook.sh
@@ -0,0 +1,32 @@
+# Qt installs the CMake package of a module's build tools (qmlcachegen, qsb,
+# lupdate, ...) next to that module, and looks for all of them below a single
+# QT_HOST_PATH.  Nixpkgs installs every module into a prefix of its own, so a
+# build has to be pointed at each module's Qt6*Tools package individually.
+# Rather than repeat those flags in every dependent, each module announces here
+# where its runnable tools are:
+#
+#   - in nativeBuildInputs (hostOffset below zero) the module is a build
+#     platform build itself, so its own prefix is the one to use;
+#   - as something a build compiles against (hostOffset zero) only a cross
+#     compiled module has to point elsewhere, namely at qtToolsPrefix, its build
+#     platform counterpart.  Natively the tools next to the module are the ones
+#     CMake finds anyway, and qtToolsPrefix is then empty.
+#
+# A module propagated to the target platform (hostOffset above zero) is of no
+# concern to this build at all.
+if (( hostOffset < 0 )) && [ -z "@qtToolsPrefix@" ]; then
+    _qtToolsPrefix=@out@
+elif (( hostOffset == 0 )); then
+    _qtToolsPrefix=@qtToolsPrefix@
+else
+    _qtToolsPrefix=
+fi
+
+if [ -n "$_qtToolsPrefix" ]; then
+    for _qtToolsPackage in @qtToolsPackages@; do
+        appendToVar cmakeFlags \
+            "-D${_qtToolsPackage}_DIR=$_qtToolsPrefix/lib/cmake/${_qtToolsPackage}"
+    done
+    unset -v _qtToolsPackage
+fi
+unset -v _qtToolsPrefix
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index dfe89fe83a1e..7ef96437941d 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -95,4 +95,16 @@ else # Only set up Qt once.
     }
     addEnvHooks "$hostOffset" addQtModulePrefix
 
+    # Point builds at the CMake packages of qtbase's own build tools, the same
+    # way the Qt modules do it in ./qt-cmake-tools-hook.sh - see there for the
+    # rationale.  @qtToolsPrefix@ is empty unless this qtbase was cross
+    # compiled; the tools Qt finds through QT_HOST_PATH need no help.
+    if [ -n "@qtToolsPrefix@" ] && (( hostOffset == 0 )); then
+        for _qtToolsPackage in @qtToolsPackages@; do
+            appendToVar cmakeFlags \
+                "-D${_qtToolsPackage}_DIR=@qtToolsPrefix@/lib/cmake/${_qtToolsPackage}"
+        done
+        unset -v _qtToolsPackage
+    fi
+
 fi
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 5b4fd650fd78..4b67f94afe43 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -360,6 +360,10 @@ stdenv.mkDerivation {
             qtPluginPrefix
             qtQmlPrefix
             ;
+          qtToolsPrefix = lib.optionalString isCrossBuild "${pkgsBuildBuild.qt6.qtbase}";
+          # The other Qt6*Tools packages qtbase installs are found through
+          # QT_HOST_PATH, which it records for its dependents; this one is not.
+          qtToolsPackages = lib.optionalString withWayland "Qt6WaylandScannerTools";
         };
         meta.license = lib.licenses.mit;
       } ../../hooks/qtbase-setup-hook.sh;
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index bad86544fe92..dc8ef32cf31a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -45,13 +45,8 @@ qtModule {
   ];
 
   cmakeFlags = [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
     # for some reason doesn't get found automatically on Darwin
     "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
-  ]
-  # Conditional is required to prevent infinite recursion during a cross build
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
   ];
 
   meta.maintainers = with lib.maintainers; [
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index d8fe9773dc60..a3e3abd3ec1c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -22,7 +22,6 @@
   elfutils,
   libunwind,
   orc,
-  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -66,7 +65,6 @@ qtModule {
   cmakeFlags = [
     # don't dlopen pipewire
     "-DFEATURE_pipewire_symbolloader=0"
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
   ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
index c23a4e323fae..01d95b864055 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
@@ -4,7 +4,6 @@
   stdenv,
   qtbase,
   qtquick3d,
-  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -14,13 +13,6 @@ qtModule {
     qtquick3d
   ];
 
-  # Still doesn't cross-compile, because it's blocked explicitly:
-  # "Skipping the build as the condition "NOT CMAKE_CROSSCOMPILING" is not met."
-  cmakeFlags = [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
-    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
-  ];
-
   # Upstream explicitly skips the build when CMAKE_CROSSCOMPILING is set
   meta.broken = !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
   meta.mainProgram = "qqem";
diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
index c7180c931fbe..361ccb234d88 100644
--- a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
@@ -1,17 +1,10 @@
 {
   qtModule,
   qtbase,
-  stdenv,
-  lib,
-  pkgsBuildBuild,
 }:
 
 qtModule {
   pname = "qtshadertools";
   propagatedBuildInputs = [ qtbase ];
-  # Conditional is required to prevent infinite recursion during a cross build
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
-  ];
   meta.mainProgram = "qsb";
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 9e962b19bd13..2f872db244ac 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,6 +1,4 @@
 {
-  pkgsBuildBuild,
-  stdenv,
   lib,
   qtModule,
   qtbase,
@@ -17,10 +15,6 @@ qtModule {
   ];
   buildInputs = [ libdrm ];
 
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6WaylandScannerTools_DIR=${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6WaylandScannerTools"
-  ];
-
   meta = {
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 17ca558354b9..ea76a3a64ee9 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -7,6 +7,8 @@
   perl,
   pkg-config,
   moveBuildTree,
+  pkgsBuildBuild,
+  replaceVars,
   srcs,
   patches ? [ ],
 }:
@@ -17,6 +19,52 @@ let
   inherit (args) pname;
   version = args.version or srcs.${pname}.version;
   src = args.src or srcs.${pname}.src;
+  isCrossBuild = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  # The CMake packages of build tools that modules install, and that builds
+  # against them have to be pointed at, see ./hooks/qt-cmake-tools-hook.sh.
+  # These are only the packages of runnable tools: a module's library packages,
+  # such as Qt6ShaderTools or Qt6UiTools, must keep coming from the module built
+  # for the host platform.
+  cmakeToolsPackages = {
+    qtdeclarative = [
+      "Qt6QmlTools"
+      "Qt6QuickTools"
+    ];
+    qtgrpc = [
+      "Qt6GrpcTools"
+      "Qt6ProtobufTools"
+    ];
+    qtlottie = [ "Qt6LottieTools" ];
+    qtquick3d = [ "Qt6Quick3DTools" ];
+    qtremoteobjects = [ "Qt6RemoteObjectsTools" ];
+    qtscxml = [ "Qt6ScxmlTools" ];
+    qtshadertools = [ "Qt6ShaderToolsTools" ];
+    qttools = [
+      "Qt6LinguistTools"
+      "Qt6ToolsTools"
+    ];
+  };
+  toolsPackages = cmakeToolsPackages.${pname} or [ ];
+  # The build platform build of this very module, which is where its runnable
+  # tools live.  Referencing it is only possible, and only of use, when cross
+  # compiling: natively pkgsBuildBuild is this package set, so asking it for
+  # this module would recurse infinitely.
+  toolsPrefix = lib.optionalString (
+    isCrossBuild && toolsPackages != [ ]
+  ) "${pkgsBuildBuild.qt6.${pname}}";
+  # The hook announces these packages to everything built against this module,
+  # but it cannot do so for the module's own build, which is not a dependent of
+  # itself; pass the same flags on the command line there.
+  toolsFlags = lib.pipe toolsPackages [
+    # Leave out what the module points at itself, the way qttools does for
+    # tools that depend on how the build platform build was configured.
+    (lib.filter (
+      package: !lib.any (flag: lib.hasPrefix "-D${package}_DIR" flag) (args.cmakeFlags or [ ])
+    ))
+    (map (package: "-D${package}_DIR=${toolsPrefix}/lib/cmake/${package}"))
+    # There is nowhere else to point a native build, which finds these anyway
+    (lib.optionals (toolsPrefix != ""))
+  ];
 in
 stdenv.mkDerivation (
   args
@@ -55,6 +103,7 @@ stdenv.mkDerivation (
       # to query the version.
       "-DQT_INTERNAL_XCODE_VERSION=0.1"
     ]
+    ++ toolsFlags
     ++ args.cmakeFlags or [ ];
 
     moveToDev = false;
@@ -69,6 +118,16 @@ stdenv.mkDerivation (
     dontWrapQtApps = args.dontWrapQtApps or true;
 
     __structuredAttrs = true;
+
+    # Tell everything built against this module where to find the CMake packages
+    # of its build tools, see the hook for details.  @out@ is left to the
+    # substituteAll that fixupPhase runs on this file, as only the module's own
+    # build knows where it is installed.
+    setupHook = replaceVars ./hooks/qt-cmake-tools-hook.sh {
+      qtToolsPrefix = toolsPrefix;
+      qtToolsPackages = toString toolsPackages;
+      out = null;
+    };
   }
 )
 // {
