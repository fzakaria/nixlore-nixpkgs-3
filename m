From: "Yves Fischer" <yvesf+git@xapek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcad: 3.32.6.0 -> 27.1.0.0
Date: Sat, 02 Jan 2027 09:55:54 +0000
Message-ID: <610498.patch.3ee03ae06b7c@nixpkgs.nixlore.dev>
In-Reply-To: <610498@nixpkgs.nixlore.dev>
References: <610498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610498/commits/3ee03ae06b7cb5b8352a280db42021444aaae664
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/qcad/qcad/compare/v3.32.6.0...v27.1.0.0

Switch from Qt 5 and qmake to Qt 6 and CMake, which upstream now
targets primarily. With Qt 6, the script bindings are maintained in the
separate repositories qtjsapi and qcadjsapi, which are built together
with QCAD.

Assisted-by: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/qc/qcad/package.nix | 142 +++++++++++++++++--------------
 1 file changed, 80 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/qc/qcad/package.nix b/pkgs/by-name/qc/qcad/package.nix
index 484e0280253e..4ba2494e0bcf 100644
--- a/pkgs/by-name/qc/qcad/package.nix
+++ b/pkgs/by-name/qc/qcad/package.nix
@@ -2,24 +2,43 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cmake,
   installShellFiles,
-  pkg-config,
-  qt5,
-  boost,
-  libGLU,
-  muparser,
+  ninja,
+  qt6,
 }:
 
+let
+  version = "27.1.0.0";
+
+  # QJSEngine based script bindings, required by QCAD when built with Qt 6.
+  # Released together with QCAD, using the same version.
+  qtjsapi = fetchFromGitHub {
+    name = "qtjsapi";
+    owner = "qcad";
+    repo = "qtjsapi";
+    tag = "v${version}";
+    hash = "sha256-x+ENFttkQN0fHH5+T+gAn0lnGYw3kW3NKvqdnksHlK0=";
+  };
+  qcadjsapi = fetchFromGitHub {
+    name = "qcadjsapi";
+    owner = "qcad";
+    repo = "qcadjsapi";
+    tag = "v${version}";
+    hash = "sha256-QU7/Hf3D9b5xvNcajQi++RYQXTJjnYIXT7kE+ibzN/M=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "qcad";
-  version = "3.32.6.0";
+  inherit version;
 
   src = fetchFromGitHub {
-    name = "${finalAttrs.pname}-${finalAttrs.version}-src";
+    # the script bindings refer to the QCAD sources as ../qcad
+    name = "qcad";
     owner = "qcad";
     repo = "qcad";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7PckPPD7CWd+IQWTLhr5+vizIjPpRdva2yDOyC6t0Uc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wDVZxxIy+QMxBL5aB2XI/Q08eb4xaKyAFNfxqHWLFGM=";
   };
 
   patches = [
@@ -27,59 +46,55 @@ stdenv.mkDerivation (finalAttrs: {
     ./application-dir.patch
   ];
 
-  postPatch = ''
-    if ! [ -d src/3rdparty/qt-labs-qtscriptgenerator-${qt5.qtbase.version} ]; then
-      mkdir src/3rdparty/qt-labs-qtscriptgenerator-${qt5.qtbase.version}
-      cp \
-        src/3rdparty/qt-labs-qtscriptgenerator-5.14.0/qt-labs-qtscriptgenerator-5.14.0.pro \
-        src/3rdparty/qt-labs-qtscriptgenerator-${qt5.qtbase.version}/qt-labs-qtscriptgenerator-${qt5.qtbase.version}.pro
-    fi
+  # Build QCAD and the script bindings, which are expected in sibling
+  # directories, as one project.
+  postUnpack = ''
+    cp -r ${qtjsapi} qtjsapi
+    cp -r ${qcadjsapi} qcadjsapi
+    chmod -R u+w qtjsapi qcadjsapi
+    # Don't compile the sources of qtjsapi into qcadjsapi a second time. The
+    # duplicated static objects would be destroyed twice, crashing QCAD on exit.
+    substituteInPlace qtjsapi/generator/CMakeInclude.txt \
+      --replace-fail "target_sources(qtjsapi PUBLIC" "target_sources(qtjsapi PRIVATE"
+    cat > CMakeLists.txt <<EOF
+    cmake_minimum_required(VERSION 3.16)
+    project(qcad-all LANGUAGES C CXX)
+    add_subdirectory(qcad)
+    add_subdirectory(qtjsapi)
+    add_subdirectory(qcadjsapi)
+    EOF
   '';
 
   nativeBuildInputs = [
+    cmake
     installShellFiles
-    pkg-config
-    qt5.qmake
-    qt5.qttools
-    qt5.wrapQtAppsHook
+    ninja
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    boost
-    libGLU
-    muparser
-    qt5.qtbase
-    qt5.qtscript
-    qt5.qtsvg
-    qt5.qtxmlpatterns
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    qt5.qtmacextras
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    qt6.qttools
   ];
 
-  qmakeFlags = [
-    "MUPARSER_DIR=${muparser}"
-    "INSTALLROOT=$(out)"
-    "BOOST_DIR=${boost.dev}"
-    "QMAKE_CXXFLAGS=-std=c++14"
-  ];
+  cmakeDir = "../..";
 
-  qtWrapperArgs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix"
-      "LD_LIBRARY_PATH"
-      ":"
-      "${placeholder "out"}/lib"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--prefix"
-      "DYLD_LIBRARY_PATH"
-      ":"
-      "${placeholder "out"}/lib"
-    ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_QT6" true)
+    # The bundled opennurbs declares a minimum CMake version no longer supported by CMake 4
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+    (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_RPATH" true)
+    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" "${placeholder "out"}/lib")
+  ];
 
   installPhase = ''
     runHook preInstall
+
+    cd ..
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm555 release/qcad-bin $out/bin/qcad
@@ -99,9 +114,11 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm555 -t $out/lib release/libqcadstemmer${stdenv.hostPlatform.extensions.sharedLibrary}
     install -Dm555 -t $out/lib release/libqcadspatialindex${stdenv.hostPlatform.extensions.sharedLibrary}
     install -Dm555 -t $out/lib release/libqcadgui${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadecmaapi${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqtjsapi${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libopennurbs${stdenv.hostPlatform.extensions.sharedLibrary}
 
-    install -Dm444 -t $out/share/applications qcad.desktop
+    # QCAD looks for this name and otherwise offers to create its own desktop file
+    install -Dm444 qcad.desktop $out/share/applications/org.qcad.QCAD.desktop
     install -Dm644 scripts/qcad_icon.png $out/share/icons/hicolor/256x256/apps/org.qcad.QCAD.png
     cp -r scripts $out/lib
     cp -r plugins $out/lib/plugins
@@ -111,15 +128,13 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r linetypes $out/lib/linetypes
     cp -r ts $out/lib/ts
 
-    # workaround to fix the library browser:
-    rm -r $out/lib/plugins/sqldrivers
-    ln -s -t $out/lib/plugins ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}/sqldrivers
-
-    rm -r $out/lib/plugins/printsupport
-    ln -s -t $out/lib/plugins ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}/printsupport
-
-    rm -r $out/lib/plugins/imageformats
-    ln -s -t $out/lib/plugins ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}/imageformats
+    # QCAD replaces the Qt plugin search path by its own plugin directory
+    for pluginDir in {${qt6.qtbase},${qt6.qtsvg}}/${qt6.qtbase.qtPluginPrefix}/{iconengines,imageformats,printsupport,sqldrivers,tls}; do
+      if [ -d "$pluginDir" ]; then
+        mkdir -p "$out/lib/plugins/$(basename "$pluginDir")"
+        ln -s -t "$out/lib/plugins/$(basename "$pluginDir")" "$pluginDir"/*
+      fi
+    done
 
     install -Dm644 scripts/qcad_icon.svg $out/share/icons/hicolor/scalable/apps/org.qcad.QCAD.svg
 
@@ -131,9 +146,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "2D CAD package based on Qt";
     homepage = "https://qcad.org";
-    license = lib.licenses.gpl3Only;
+    license = with lib.licenses; [
+      gpl3Only
+      mit # qtjsapi
+    ];
     mainProgram = "qcad";
     maintainers = with lib.maintainers; [ yvesf ];
-    platforms = qt5.qtbase.meta.platforms;
+    platforms = qt6.qtbase.meta.platforms;
   };
 })
