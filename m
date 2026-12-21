From: "mourogurt" <maxis1191@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qodeassist-plugin: remove unmaintained package
Date: Mon, 21 Dec 2026 13:29:39 +0000
Message-ID: <605537.patch.d05982e8c164@nixpkgs.nixlore.dev>
In-Reply-To: <605537@nixpkgs.nixlore.dev>
References: <605537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605537/commits/d05982e8c16476c33af251dd00b3092a462e3581
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Palm1r/QodeAssist

Assisted-by: DeepSeek Harness (kimi-coding/k3.1-pro)
---
 .../libraries/qodeassist-plugin/default.nix   | 77 -------------------
 pkgs/top-level/qt6-packages.nix               |  2 -
 2 files changed, 79 deletions(-)
 delete mode 100644 pkgs/development/libraries/qodeassist-plugin/default.nix

diff --git a/pkgs/development/libraries/qodeassist-plugin/default.nix b/pkgs/development/libraries/qodeassist-plugin/default.nix
deleted file mode 100644
index 29cf2d04facf..000000000000
--- a/pkgs/development/libraries/qodeassist-plugin/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  runCommand,
-  cmake,
-  pkg-config,
-  qttools,
-  ninja,
-  cups,
-  curl,
-  libGL,
-  qtbase,
-  qt5compat,
-  qtcreator,
-  vulkan-headers,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qodeassist-plugin";
-  version = "0.9.11";
-
-  src = fetchFromGitHub {
-    owner = "Palm1r";
-    repo = "QodeAssist";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8GU19EWxwxHyjmSVBzTiz5qTrQr5WhLpWowispKUSyQ=";
-  };
-
-  dontWrapQtApps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    ninja
-    (qttools.override { withClang = true; })
-  ];
-
-  buildInputs = [
-    cups
-    curl
-    libGL
-    qtbase
-    qt5compat
-    qtcreator
-    vulkan-headers
-  ];
-
-  outputs = [ "out" ];
-
-  cmakeFlags = [ ];
-
-  installPhase = "mkdir -p $out; cp -R lib $out/";
-
-  passthru.tests = {
-    test-version = runCommand "${finalAttrs.pname}-test" { } ''
-      QT_QPA_PLATFORM="offscreen" ${
-        lib.getExe (qtcreator.withPackages [ finalAttrs.finalPackage ])
-      } --version > $out
-      cat $out | grep 'qodeassist ${finalAttrs.version}'
-    '';
-  };
-
-  meta = {
-    description = "AI-powered coding assistant plugin for Qt Creator";
-    longDescription = ''
-      QodeAssist is an AI-powered coding assistant plugin for Qt Creator.
-      It provides intelligent code completion and suggestions for C++ and QML,
-      leveraging large language models through local providers like Ollama.
-      Enhance your coding productivity with context-aware AI assistance directly
-      in your Qt development environment.
-    '';
-    homepage = "https://github.com/Palm1r/QodeAssist";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.zatm8 ];
-    platforms = qtcreator.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 0be5b04a4763..674b1b87dc5a 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -106,8 +106,6 @@ makeScopeWithSplicing' {
         inherit (pkgs.lomiri-qt6) cmake-extras;
       };
 
-      qodeassist-plugin = callPackage ../development/libraries/qodeassist-plugin { };
-
       qt6ct = callPackage ../tools/misc/qt6ct { };
 
       qt-color-widgets = callPackage ../development/libraries/qt-color-widgets { };
