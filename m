From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_gmic-qt:_2.7.1_=E2=86=92_2.7.5?=
Date: Wed, 27 Nov 2019 21:37:38 +0000
Message-ID: <74375.patch.537109e9ca24@nixpkgs.nixlore.dev>
In-Reply-To: <74375@nixpkgs.nixlore.dev>
References: <74375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74375/commits/537109e9ca24c3752f992b428d638e56320e6a83
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Update (https://github.com/c-koi/gmic-qt/compare/v.2.7.1...v.2.7.5)
* Fix GIMP build
* Stop vendoring gmic
---
 pkgs/tools/graphics/gmic-qt/default.nix       | 89 +++++++++++--------
 .../gmic-qt/fix-gimp-plugin-path.patch        | 21 -----
 pkgs/tools/graphics/gmic/default.nix          |  2 +
 3 files changed, 52 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/tools/graphics/gmic-qt/fix-gimp-plugin-path.patch

diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index cb0862c63736..6fa927fd300e 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -19,6 +19,7 @@
 , krita ? null
 , gimp ? null
 , qtbase
+, gmic
 , qttools
 }:
 
@@ -52,60 +53,63 @@ assert lib.assertMsg (builtins.all (d: d != null) variants.${variant}.extraDeps
 
 mkDerivation rec {
   pname = "gmic-qt${lib.optionalString (variant != "standalone") ''-${variant}''}";
-  version = "2.7.1";
-
-  gmic-community = fetchFromGitHub {
-    owner = "dtschump";
-    repo = "gmic-community";
-    rev = "3fd528f20a2a7d651e96078c205ff21efb9cdd1a";
-    sha256 = "08d37b49qgh5d4rds7hvr5wjj4p1y8cnbidz1cyqsibq0555pwq2";
-  };
-
-  CImg = fetchFromGitLab {
-    domain = "framagit.org";
-    owner = "dtschump";
-    repo = "CImg";
-    rev = "v.${version}";
-    sha256 = "1mfkjvf5r3ppc1dd6yvqn7xlhgzfg9k1k5v2sq2k9m70g8p7rgpd";
-  };
-
-  gmic_stdlib = fetchurl {
-    name = "gmic_stdlib.h";
-    url = "http://gmic.eu/gmic_stdlib${lib.replaceStrings ["."] [""] version}.h";
-    sha256 = "0v12smknr1s44s6wq2gbnw0hb98xrwp6i3zg9wf49cl7s9qf76j3";
-  };
-
-  gmic = fetchFromGitHub {
+  version = "2.7.5";
+
+  # gmic-community = fetchFromGitHub {
+  #   owner = "dtschump";
+  #   repo = "gmic-community";
+  #   rev = "3fd528f20a2a7d651e96078c205ff21efb9cdd1a";
+  #   sha256 = "08d37b49qgh5d4rds7hvr5wjj4p1y8cnbidz1cyqsibq0555pwq2";
+  # };
+
+  # CImg = fetchFromGitLab {
+  #   domain = "framagit.org";
+  #   owner = "dtschump";
+  #   repo = "CImg";
+  #   rev = "v.${version}";
+  #   sha256 = "19qmndmaj7wykbq590c5jy2qjgqhf17vq7f620gv40i6jwsfmw87";
+  # };
+
+  # gmic_stdlib = fetchurl {
+  #   name = "gmic_stdlib.h";
+  #   url = "http://gmic.eu/gmic_stdlib${lib.replaceStrings ["."] [""] version}.h";
+  #   sha256 = "1brdhgss1yz09cwvjk4nnkgaxis0m26bpln4iq719fpax8z7xv3h";
+  # };
+
+  gmic_src = fetchFromGitHub {
     owner = "dtschump";
     repo = "gmic";
     rev = "v.${version}";
-    sha256 = "0pa6kflr1gqgzh8rk7bylvkxs989r5jy0q7b62mnzx8895slwfb5";
+    sha256 = "1xh3mxmkjaqk36asrpammj1nwvjz3cc1l47bz44r80xfm7pimisy";
   };
 
-  gmic_qt = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "c-koi";
     repo = "gmic-qt";
     rev = "v.${version}";
-    sha256 = "08a0660083wv5fb1w9qqhm4f8cfwbqq723qzqq647mid1n7sy959";
+    sha256 = "1zn7wfs7zdmmm6nblnwrkhi14f1nlnvrg8k4d5g1myvd36rw0378";
   };
 
   patches = [
-    # Install GIMP plug-in to a correct destination
-    # https://github.com/c-koi/gmic-qt/pull/78
-    ./fix-gimp-plugin-path.patch
+    # allow using system gmic
+    (fetchpatch {
+      url = "https://github.com/c-koi/gmic-qt/pull/81.patch";
+      sha256 = "0a9y2ynj33pv40gpmz7zxdzn4qdk9nnl7wyxp8g0yn1n6jzfzbr4";
+    })
   ];
 
-  unpackPhase = ''
-    cp -r ${gmic} gmic
-    ln -s ${gmic-community} gmic-community
-    cp -r ${gmic_qt} gmic_qt
-    chmod -R +w gmic gmic_qt
-    ln -s ${CImg} CImg
+  # unpackPhase = ''
+  #   # cp -r ${gmic_src} gmic
+  #   ln -s ${gmic-community} gmic-community
+  #   cp -r ${gmic_qt} gmic_qt
+  #   # chmod -R +w gmic gmic_qt
+  #   chmod -R +w gmic_qt
+  #   ln -s ${CImg} CImg
 
-    cp ${gmic_stdlib} gmic/src/gmic_stdlib.h
+  #   # cp ${gmic_stdlib} gmic/src/gmic_stdlib.h
 
-    cd gmic_qt
-  '';
+  #   cd gmic_qt
+  # '';
 
   nativeBuildInputs = [
     cmake
@@ -114,6 +118,7 @@ mkDerivation rec {
 
   buildInputs = [
     qtbase
+    gmic
     qttools
     fftw
     zlib
@@ -128,8 +133,14 @@ mkDerivation rec {
 
   cmakeFlags = [
     "-DGMIC_QT_HOST=${if variant == "standalone" then "none" else variant}"
+    "-DGMIC_PATH=${gmic_src}/src"
+    "-DENABLE_DYNAMIC_LINKING=ON"
+    "-DENABLE_SYSTEM_GMIC=ON"
   ];
 
+  # TODO: since we split gimp into multiple outputs, the pc file contains absolute paths
+  PKG_CONFIG_GIMP_2_0_GIMPLIBDIR = "${placeholder "out"}/lib/gimp/2.0";
+
   postFixup = lib.optionalString (variant == "gimp") ''
     echo "wrapping $out/${gimp.targetPluginDir}/gmic_gimp_qt"
     wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt"
diff --git a/pkgs/tools/graphics/gmic-qt/fix-gimp-plugin-path.patch b/pkgs/tools/graphics/gmic-qt/fix-gimp-plugin-path.patch
deleted file mode 100644
index ac0600fb76c3..000000000000
--- a/pkgs/tools/graphics/gmic-qt/fix-gimp-plugin-path.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 1483056..26d2b9a 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -473,6 +473,7 @@
- 
-     execute_process(COMMAND gimptool-2.0 --libs-noui OUTPUT_VARIABLE GIMP2_LIBRARIES OUTPUT_STRIP_TRAILING_WHITESPACE)
-     execute_process(COMMAND gimptool-2.0 --cflags-noui OUTPUT_VARIABLE GIMP2_INCLUDE_DIRS OUTPUT_STRIP_TRAILING_WHITESPACE)
-+    execute_process(COMMAND pkg-config gimp-2.0 --define-variable=prefix=${CMAKE_INSTALL_PREFIX} --variable gimplibdir OUTPUT_VARIABLE GIMP2_PKGLIBDIR OUTPUT_STRIP_TRAILING_WHITESPACE)
-     set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${GIMP2_INCLUDE_DIRS}")
- 
-     set (gmic_qt_SRCS ${gmic_qt_SRCS} src/Host/Gimp/host_gimp.cpp)
-@@ -484,7 +485,7 @@
-       ${GIMP2_LIBRARIES}
-       ${gmic_qt_LIBRARIES}
-       )
--    install(TARGETS gmic_gimp_qt RUNTIME DESTINATION bin)
-+    install(TARGETS gmic_gimp_qt RUNTIME DESTINATION "${GIMP2_PKGLIBDIR}/plug-ins")
- 
- elseif (${GMIC_QT_HOST} STREQUAL "krita")
- 
diff --git a/pkgs/tools/graphics/gmic/default.nix b/pkgs/tools/graphics/gmic/default.nix
index eb7ad6abb35f..82451e69c896 100644
--- a/pkgs/tools/graphics/gmic/default.nix
+++ b/pkgs/tools/graphics/gmic/default.nix
@@ -13,6 +13,8 @@
 , libpng
 }:
 
+# gmic fails to link https://framagit.org/dtschump/gmic/issues/5
+
 stdenv.mkDerivation rec {
   pname = "gmic";
   version = "2.7.5";
