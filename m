From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] qt6: find each module's Qt6*Tools CMake packages through a setup hook
Date: Sun, 09 Aug 2026 12:12:27 +0000
Message-ID: <550761.patch.5cf310a05d12@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/5cf310a05d120d82aed7f35b3a9dc56e9d87f53c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121227.cseoHHxqc3lADVEAPOEEA46szlL6kSVK4p9K3URyg9g@z>

Qt installs the CMake package of a module's build tools (qmlcachegen,
qsb, lupdate, ...) next to that module, and looks for all of them below
a single QT_HOST_PATH. Nixpkgs installs every module into a prefix of
its own, so a cross build has to be pointed at each Qt6*Tools package
individually. So far that meant repeating -DQt6<X>Tools_DIR in every
dependent, which every Qt application outside of this tree would have
had to do as well.

Each module now builds its own setup hook with makeQtToolsHook, naming
the tool packages it installs, so that it tells everything built against
it where its runnable tools are: the packages of its build platform
counterpart when it was cross compiled, and its own when it is in
nativeBuildInputs. A module's own build cannot be served by the hook,
not being a dependent of itself, so the same flags are generated on its
command line from the same hook, bar those it already points somewhere
itself, as qttools does for tools that depend on withClang. qtbase has
such a hook appended to its own, for the one tool package of its own
that a cross build has not been able to find without help.

This also removes the flags that predate this branch, among them
-DQt6ShaderToolsTools_DIR pointing at lib/cmake/Qt6ShaderTools.

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/development/libraries/qt-6/default.nix   |  1 +
 .../qt-6/hooks/qt-cmake-tools-hook.sh         | 32 +++++++++++++++
 .../libraries/qt-6/make-qt-tools-hook.nix     | 41 +++++++++++++++++++
 .../libraries/qt-6/modules/qtbase/default.nix | 14 ++++++-
 .../qt-6/modules/qtdeclarative/default.nix    | 15 ++++---
 .../libraries/qt-6/modules/qtgrpc.nix         | 10 ++++-
 .../libraries/qt-6/modules/qtlottie.nix       |  9 +++-
 .../qt-6/modules/qtmultimedia/default.nix     |  2 -
 .../libraries/qt-6/modules/qtquick3d.nix      |  9 +++-
 .../qt-6/modules/qtquickeffectmaker.nix       |  8 ----
 .../qt-6/modules/qtremoteobjects.nix          |  9 +++-
 .../libraries/qt-6/modules/qtscxml.nix        |  9 +++-
 .../libraries/qt-6/modules/qtshadertools.nix  | 16 ++++----
 .../qt-6/modules/qttools/default.nix          | 10 ++++-
 .../libraries/qt-6/modules/qtwayland.nix      |  6 ---
 pkgs/development/libraries/qt-6/qtModule.nix  | 18 ++++++++
 16 files changed, 172 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/hooks/qt-cmake-tools-hook.sh
 create mode 100644 pkgs/development/libraries/qt-6/make-qt-tools-hook.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 6f1489005a12..bf478d070d3c 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -61,6 +61,7 @@ let
       qtModule = callPackage ./qtModule.nix {
         inherit darwinVersionInputs;
       };
+      makeQtToolsHook = callPackage ./make-qt-tools-hook.nix { };
 
       qtbase = callPackage ./modules/qtbase {
         withGtk3 = !stdenv.hostPlatform.isMinGW;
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
diff --git a/pkgs/development/libraries/qt-6/make-qt-tools-hook.nix b/pkgs/development/libraries/qt-6/make-qt-tools-hook.nix
new file mode 100644
index 000000000000..50eedd38d226
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/make-qt-tools-hook.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  pkgsBuildBuild,
+  replaceVarsWith,
+}:
+
+# Builds the setup hook with which a Qt module tells everything built against it
+# where the CMake packages of its build tools are, see
+# ./hooks/qt-cmake-tools-hook.sh.  Only packages of runnable tools belong here:
+# a module's library packages, such as Qt6ShaderTools or Qt6UiTools, must keep
+# coming from the module built for the host platform.
+{
+  # The package installing the tools, named as this package set's attribute for
+  # it; its build platform build is where they can be run from when cross
+  # compiling.
+  pname,
+  cmakeFileNames,
+}:
+
+let
+  # Referencing a build platform build is only possible, and only of use, when
+  # cross compiling: natively pkgsBuildBuild is this package set, so asking it
+  # for the package would recurse infinitely.
+  qtToolsPrefix = lib.optionalString (
+    !stdenv.buildPlatform.canExecute stdenv.hostPlatform
+  ) "${pkgsBuildBuild.qt6.${pname}}";
+in
+replaceVarsWith {
+  src = ./hooks/qt-cmake-tools-hook.sh;
+  replacements = {
+    inherit qtToolsPrefix;
+    qtToolsPackages = toString cmakeFileNames;
+    # Left to the substituteAll that the fixupPhase of the module runs on this
+    # file, as only its own build knows where it is installed.
+    out = null;
+  };
+  # qtModule passes the same flags on the command line of the module's own
+  # build, which the hook cannot serve, not being a dependent of itself.
+  passthru = { inherit cmakeFileNames qtToolsPrefix; };
+}
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 72e74603ee73..e0b50a9142c6 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -11,6 +11,7 @@
   pkg-config,
   copyPathToStore,
   replaceVars,
+  makeQtToolsHook,
   which,
   cmake,
   ninja,
@@ -92,6 +93,7 @@
 }:
 
 let
+  pname = "qtbase";
   isCrossBuild = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   fix_qt_builtin_paths = copyPathToStore ../../hooks/fix-qt-builtin-paths.sh;
   fix_qt_module_paths = copyPathToStore ../../hooks/fix-qt-module-paths.sh;
@@ -99,7 +101,7 @@ let
   qtQmlPrefix = "lib/qt-6/qml";
 in
 stdenv.mkDerivation {
-  pname = "qtbase";
+  inherit pname;
 
   inherit src version;
 
@@ -351,6 +353,16 @@ stdenv.mkDerivation {
       # is what makes it this derivation's output rather than another's.
       out = null;
     })
+  ]
+  # Announces the one tool package qtbase installs that a cross build has not
+  # been able to find on its own.
+  ++ lib.optionals withWayland [
+    (makeQtToolsHook {
+      inherit pname;
+      cmakeFileNames = [
+        "Qt6WaylandScannerTools"
+      ];
+    })
   ];
 
   passthru = {
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index bad86544fe92..25b647527115 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -1,5 +1,6 @@
 {
   qtModule,
+  makeQtToolsHook,
   qtbase,
   qtlanguageserver,
   qtshadertools,
@@ -13,7 +14,7 @@
   fetchpatch,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qtdeclarative";
 
   propagatedBuildInputs = [
@@ -45,15 +46,17 @@ qtModule {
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
 
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6QmlTools"
+      "Qt6QuickTools"
+    ];
+  };
   meta.maintainers = with lib.maintainers; [
     nickcao
     outfoxxed
diff --git a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
index 15ca4905c05b..39c5b6fea571 100644
--- a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
@@ -1,12 +1,13 @@
 {
   qtModule,
+  makeQtToolsHook,
   qtbase,
   qtdeclarative,
   protobuf,
   grpc,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qtgrpc";
 
   propagatedBuildInputs = [
@@ -21,4 +22,11 @@ qtModule {
   nativeBuildInputs = [
     protobuf # for protoc executable
   ];
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6GrpcTools"
+      "Qt6ProtobufTools"
+    ];
+  };
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtlottie.nix b/pkgs/development/libraries/qt-6/modules/qtlottie.nix
index c1cefda1984c..87d314ec26ca 100644
--- a/pkgs/development/libraries/qt-6/modules/qtlottie.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtlottie.nix
@@ -1,13 +1,20 @@
 {
   qtModule,
+  makeQtToolsHook,
   qtbase,
   qtdeclarative,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qtlottie";
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
   ];
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6LottieTools"
+    ];
+  };
 }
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
diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 4c799cfd563d..00037b688911 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -1,12 +1,13 @@
 {
   qtModule,
+  makeQtToolsHook,
   qtbase,
   qtdeclarative,
   qtquicktimeline,
   openssl,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qtquick3d";
   propagatedBuildInputs = [
     qtbase
@@ -14,4 +15,10 @@ qtModule {
     qtquicktimeline
   ];
   buildInputs = [ openssl ];
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6Quick3DTools"
+    ];
+  };
 }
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
diff --git a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
index 468f6e355a72..555d8e3639dc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
@@ -1,12 +1,13 @@
 {
   qtModule,
+  makeQtToolsHook,
   qtbase,
   qtconnectivity,
   qtdeclarative,
   qtwebsockets,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qtremoteobjects";
   propagatedBuildInputs = [
     qtbase
@@ -14,4 +15,10 @@ qtModule {
     qtdeclarative
     qtwebsockets
   ];
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6RemoteObjectsTools"
+    ];
+  };
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtscxml.nix b/pkgs/development/libraries/qt-6/modules/qtscxml.nix
index a0a821a302e0..d0e3d564ba75 100644
--- a/pkgs/development/libraries/qt-6/modules/qtscxml.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtscxml.nix
@@ -1,13 +1,20 @@
 {
   qtModule,
+  makeQtToolsHook,
   qtbase,
   qtdeclarative,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qtscxml";
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
   ];
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6ScxmlTools"
+    ];
+  };
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
index c7180c931fbe..201345cf54fc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
@@ -1,17 +1,17 @@
 {
   qtModule,
+  makeQtToolsHook,
   qtbase,
-  stdenv,
-  lib,
-  pkgsBuildBuild,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qtshadertools";
   propagatedBuildInputs = [ qtbase ];
-  # Conditional is required to prevent infinite recursion during a cross build
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
-  ];
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6ShaderToolsTools"
+    ];
+  };
   meta.mainProgram = "qsb";
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index 58b02aecc297..53ccab37f683 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -1,6 +1,7 @@
 {
   pkgsBuildBuild,
   qtModule,
+  makeQtToolsHook,
   stdenv,
   lib,
   qtbase,
@@ -11,7 +12,7 @@
   withClang ? false,
 }:
 
-qtModule {
+qtModule rec {
   pname = "qttools";
 
   postPatch = ''
@@ -59,4 +60,11 @@ qtModule {
     mkdir -p "$dev"
     ln -s "$out/bin" "$dev/bin"
   '';
+  setupHook = makeQtToolsHook {
+    inherit pname;
+    cmakeFileNames = [
+      "Qt6LinguistTools"
+      "Qt6ToolsTools"
+    ];
+  };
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
index 17ca558354b9..4eff295d7628 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -17,6 +17,22 @@ let
   inherit (args) pname;
   version = args.version or srcs.${pname}.version;
   src = args.src or srcs.${pname}.src;
+  # What the module's setup hook, if it has one, announces to everything built
+  # against it, see ./make-qt-tools-hook.nix.  The hook cannot serve the
+  # module's own build, which is not a dependent of itself; pass the same flags
+  # on the command line there.
+  toolsPackages = args.setupHook.cmakeFileNames or [ ];
+  toolsPrefix = args.setupHook.qtToolsPrefix or "";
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
@@ -55,6 +71,7 @@ stdenv.mkDerivation (
       # to query the version.
       "-DQT_INTERNAL_XCODE_VERSION=0.1"
     ]
+    ++ toolsFlags
     ++ args.cmakeFlags or [ ];
 
     moveToDev = false;
@@ -69,6 +86,7 @@ stdenv.mkDerivation (
     dontWrapQtApps = args.dontWrapQtApps or true;
 
     __structuredAttrs = true;
+
   }
 )
 // {
