From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librdf_raptor2: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 19:05:44 +0000
Message-ID: <595732.patch.036280631354@nixpkgs.nixlore.dev>
In-Reply-To: <595732@nixpkgs.nixlore.dev>
References: <595732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595732/commits/0362806313549a78dce09f0bf0f20db7b4a65a3e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130190544.SKxAoZtzYCE81Gxqdo6NPjrJ7xXjL7SIFbFNWEj20S8@z>

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/librdf_raptor2/package.nix | 27 ++++++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/librdf_raptor2/package.nix b/pkgs/by-name/li/librdf_raptor2/package.nix
index 033ea6cbba90..3c7d5224dcb2 100644
--- a/pkgs/by-name/li/librdf_raptor2/package.nix
+++ b/pkgs/by-name/li/librdf_raptor2/package.nix
@@ -12,23 +12,24 @@
   flex,
   fetchpatch,
   static ? stdenv.hostPlatform.isStatic,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "raptor2";
   version = "2.0.16";
-  underscoredVersion = lib.strings.replaceStrings [ "." ] [ "_" ] version;
+  underscoredVersion = lib.strings.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
 
   src = fetchFromGitHub {
     owner = "dajobe";
     repo = "raptor";
-    rev = "${pname}_${underscoredVersion}";
+    tag = "raptor2_${finalAttrs.underscoredVersion}";
     hash = "sha256-Eic63pV2p154YkSmkqWr86fGTr+XmVGy5l5/6q14LQM=";
   };
 
   cmakeFlags = [
     # Build defaults to static libraries.
-    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!static))
   ];
 
   patches = [
@@ -62,8 +63,22 @@ stdenv.mkDerivation rec {
       --replace-fail \
         'CMAKE_MINIMUM_REQUIRED(VERSION 2.8.7)' \
         'CMAKE_MINIMUM_REQUIRED(VERSION 3.10)'
+
+    # Install the CMake config where find_package can locate it.
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail \
+        'DESTINATION  ''${CMAKE_INSTALL_LIBDIR}/cmake)' \
+        'DESTINATION  ''${CMAKE_INSTALL_LIBDIR}/cmake/Raptor2)'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "RDF Parser Toolkit";
     mainProgram = "rapper";
@@ -74,5 +89,7 @@ stdenv.mkDerivation rec {
     ];
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "raptor2" ];
+    cmakeConfigModules = [ "Raptor2" ];
   };
-}
+})
