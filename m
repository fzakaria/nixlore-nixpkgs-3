From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.libqofono: 0.124 -> 0.133
Date: Sat, 19 Dec 2026 02:48:22 +0000
Message-ID: <604494.patch.13b51383b92e@nixpkgs.nixlore.dev>
In-Reply-To: <604494@nixpkgs.nixlore.dev>
References: <604494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604494/commits/13b51383b92ee590751031b3570dbb75671a922c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-they-re-shock-full-of-hardcoded-FHS.patch | 29 --------
 .../libraries/libqofono/default.nix           | 66 +++++++++++++------
 2 files changed, 46 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/libraries/libqofono/0001-NixOS-Skip-tests-they-re-shock-full-of-hardcoded-FHS.patch

diff --git a/pkgs/development/libraries/libqofono/0001-NixOS-Skip-tests-they-re-shock-full-of-hardcoded-FHS.patch b/pkgs/development/libraries/libqofono/0001-NixOS-Skip-tests-they-re-shock-full-of-hardcoded-FHS.patch
deleted file mode 100644
index b93562a663ce..000000000000
--- a/pkgs/development/libraries/libqofono/0001-NixOS-Skip-tests-they-re-shock-full-of-hardcoded-FHS.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 8b508d427c4fd472639ba8d4a0d3b8ab69e3f2e3 Mon Sep 17 00:00:00 2001
-From: Samuel Dionne-Riel <samuel@dionne-riel.com>
-Date: Tue, 30 Mar 2021 16:37:52 -0400
-Subject: [PATCH] [NixOS] Skip tests, they're shock-full of hardcoded FHS paths
-
----
- libqofono.pro | 4 +---
- 1 file changed, 1 insertion(+), 3 deletions(-)
-
-diff --git a/libqofono.pro b/libqofono.pro
-index 60d0b89..638a4a8 100644
---- a/libqofono.pro
-+++ b/libqofono.pro
-@@ -1,5 +1,5 @@
- TEMPLATE = subdirs
--SUBDIRS += src plugin test ofonotest
-+SUBDIRS += src plugin
- OTHER_FILES += \
-   rpm/libqofono-qt5.spec \
-   TODO \
-@@ -7,5 +7,3 @@ OTHER_FILES += \
- 
- src.target = src-target
- plugin.depends = src-target
--test.depends = src-target
--ofonotest.depends = src-target
--- 
-2.28.0
-
diff --git a/pkgs/development/libraries/libqofono/default.nix b/pkgs/development/libraries/libqofono/default.nix
index 1c557d9c46e0..edb303c3f1ce 100644
--- a/pkgs/development/libraries/libqofono/default.nix
+++ b/pkgs/development/libraries/libqofono/default.nix
@@ -1,46 +1,53 @@
 {
   lib,
   replaceVars,
-  mkDerivation,
+  stdenv,
   fetchFromGitHub,
   gitUpdater,
+  testers,
   mobile-broadband-provider-info,
-  qmake,
+  cmake,
   qtbase,
   qtdeclarative,
 }:
 
-mkDerivation rec {
+let
+  qtMajorVersion = lib.versions.major qtbase.version;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "libqofono";
-  version = "0.124";
+  version = "0.133";
 
   src = fetchFromGitHub {
     owner = "sailfishos";
     repo = "libqofono";
-    rev = version;
-    hash = "sha256-fI7RS0V8wrsJ2AZAyjVgHmG+c13DXdo6xTjIlGbOHI8=";
+    tag = finalAttrs.version;
+    hash = "sha256-TbF1SvOzmhAfty7oZhiU0+SPqG3vIGWtXiemHIdllDY=";
   };
 
   patches = [
     (replaceVars ./0001-NixOS-provide-mobile-broadband-provider-info-path.patch {
       mobileBroadbandProviderInfo = mobile-broadband-provider-info;
     })
-    ./0001-NixOS-Skip-tests-they-re-shock-full-of-hardcoded-FHS.patch
   ];
 
-  # Replaces paths from the Qt store path to this library's store path.
-  postPatch = ''
-    substituteInPlace src/src.pro \
-      --replace /usr $out \
-      --replace '$$[QT_INSTALL_PREFIX]' "$out" \
-      --replace 'target.path = $$[QT_INSTALL_LIBS]' "target.path = $out/lib"
-
-    substituteInPlace plugin/plugin.pro \
-      --replace '$$[QT_INSTALL_QML]' $out'/${qtbase.qtQmlPrefix}'
-  '';
+  postPatch =
+    # Skip tests, they're shock-full of hardcoded FHS paths
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'add_subdirectory(test)' "" \
+        --replace-fail 'add_subdirectory(ofonotest)' ""
+    ''
+    # Replaces paths from the Qt store path to this library's store path.
+    + ''
+      substituteInPlace plugin/CMakeLists.txt \
+        --replace-fail \
+          'DESTINATION ''${CMAKE_INSTALL_LIBDIR}/qt''${QT_MAJOR_VERSION}/qml' \
+          'DESTINATION ${placeholder "out"}/${qtbase.qtQmlPrefix}'
+    '';
 
   nativeBuildInputs = [
-    qmake
+    cmake
   ];
 
   buildInputs = [
@@ -48,7 +55,23 @@ mkDerivation rec {
     qtdeclarative
   ];
 
-  passthru.updateScript = gitUpdater { };
+  # Library
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.strings.cmakeFeature "QT_MAJOR_VERSION" qtMajorVersion)
+  ];
+
+  # See postPatch
+  doCheck = false;
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     description = "Library for accessing the ofono daemon, and declarative plugin for it";
@@ -56,5 +79,8 @@ mkDerivation rec {
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "qofono-qt${qtMajorVersion}"
+    ];
   };
-}
+})
