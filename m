From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellarium: 26.3 -> 26.4
Date: Tue, 29 Dec 2026 12:18:23 +0000
Message-ID: <608907.patch.d6d936e894a3@nixpkgs.nixlore.dev>
In-Reply-To: <608907@nixpkgs.nixlore.dev>
References: <608907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608907/commits/d6d936e894a3a342aedfd2de57de9a23d17677d3
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stellarium/stellarium/releases/tag/v26.4
---
 pkgs/by-name/st/stellarium/package.nix | 54 ++++++++++++--------------
 1 file changed, 24 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/st/stellarium/package.nix b/pkgs/by-name/st/stellarium/package.nix
index 8e3ded1ccf12..b2c0dd98761e 100644
--- a/pkgs/by-name/st/stellarium/package.nix
+++ b/pkgs/by-name/st/stellarium/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   perl,
   wrapGAppsHook3,
@@ -13,8 +12,8 @@
   libnova,
   exiv2,
   nlopt,
-  testers,
-  xvfb-run,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
   gitUpdater,
   md4c,
   withQtWebEngine ? lib.meta.availableOn stdenv.hostPlatform qt6.qtwebengine,
@@ -22,22 +21,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stellarium";
-  version = "26.3";
+  version = "26.4";
 
   src = fetchFromGitHub {
     owner = "Stellarium";
     repo = "stellarium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eEq5ubQLF2VaukpLG0pHSbIudChZwEIUdRteeY7VbpI=";
+    hash = "sha256-r+UEgrlOEUatHafN6fjZDbztp9A9mxCjKny3RYBUjIY=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/stellarium/-/raw/ab559b6e9349569278f83c2dfc83990e971a8cb2/qt-6.10.patch";
-      hash = "sha256-a7zC9IQOj93VnPy8Bj/fLe4oJux7I4Edgj5OaKI4TZU=";
-    })
-  ];
-
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'SET(CMAKE_INSTALL_PREFIX "''${PROJECT_BINARY_DIR}/Stellarium.app/Contents")' \
@@ -46,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "\''${_qt_bin_dir}/../" "${qt6.qtmultimedia}/lib/qt-6/"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     perl
@@ -60,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtpositioning
     qt6.qtmultimedia
     qt6.qtserialport
+    qt6.qtspeech
     calcmysky
     qt6Packages.qxlsx
     indilib
@@ -75,16 +71,17 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtwebengine
   ];
 
-  preConfigure = ''
-    export SOURCE_DATE_EPOCH=$(date -d 20${lib.versions.major finalAttrs.version}0101 +%s)
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     export LC_ALL=en_US.UTF-8
   '';
 
   # fatal error: 'QtSerialPort/QSerialPortInfo' file not found
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-F${qt6.qtserialport}/lib";
 
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_TESTING" true) ];
+
+  doCheck = true;
+
   dontWrapGApps = true;
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -95,25 +92,22 @@ stdenv.mkDerivation (finalAttrs: {
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = ''
-        # Create a temporary home directory because stellarium aborts with an
-        # error if it can't write some configuration files.
-        tmpdir=$(mktemp -d)
-
-        # stellarium can't be run in headless mode, therefore we need xvfb-run.
-        HOME="$tmpdir" ${lib.getExe xvfb-run} stellarium --version
-      '';
-    };
-    updateScript = gitUpdater { rev-prefix = "v"; };
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  doInstallCheck = true;
+  # The unit tests and `stellarium --version` need a Qt platform, but the sandbox has no display.
+  env.QT_QPA_PLATFORM = "offscreen";
+  versionCheckKeepEnvironment = "HOME QT_QPA_PLATFORM";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Free open-source planetarium";
     mainProgram = "stellarium";
     homepage = "https://stellarium.org/";
+    changelog = "https://github.com/Stellarium/stellarium/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ kilianar ];
