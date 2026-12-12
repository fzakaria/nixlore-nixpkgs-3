From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] looking-glass-client: fix for nettle_4
Date: Sat, 12 Dec 2026 15:19:57 +0000
Message-ID: <601400.patch.49a5117f1f02@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/49a5117f1f02071a10bb5bfb576a27cf99686410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151957.210FMA3po7MgG-ibAWFbnrSCSKAJKpkP4WT4rM3T4Fo@z>

---
 .../nanosvg-unvendor.diff                     |  6 ++---
 .../lo/looking-glass-client/package.nix       | 23 +++++++++++++------
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/lo/looking-glass-client/nanosvg-unvendor.diff b/pkgs/by-name/lo/looking-glass-client/nanosvg-unvendor.diff
index 08f7d4ce7d49..711d1c68aa1f 100644
--- a/pkgs/by-name/lo/looking-glass-client/nanosvg-unvendor.diff
+++ b/pkgs/by-name/lo/looking-glass-client/nanosvg-unvendor.diff
@@ -1,7 +1,7 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
+diff --git a/client/CMakeLists.txt b/client/CMakeLists.txt
 index 3755adc..55e1eb3 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
+--- a/client/CMakeLists.txt
++++ b/client/CMakeLists.txt
 @@ -25,6 +25,7 @@ include(OptimizeForNative) # option(OPTIMIZE_FOR_NATIVE)
  include(UninstallTarget)
 
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 4860b936c30f..3c15769c09b6 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -2,11 +2,12 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   cmake,
   freefont_ttf,
   spice-protocol,
-  nettle,
+  nettle_4,
   libbfd,
   fontconfig,
   libffi,
@@ -53,8 +54,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./nanosvg-unvendor.diff
+    (fetchpatch {
+      # nettle 4 compat
+      # https://github.com/gnif/LookingGlass/pull/1271
+      url = "https://github.com/gnif/PureSpice/commit/8177f993b04fd3193d3437c53fcc2fcd97bb938f.patch";
+      hash = "sha256-q1jdhm4vutw5sEd2V7biHTGNq8vy1Mhoy3ZRIHTAd7M=";
+      stripLen = 1;
+      extraPrefix = "repos/PureSpice/";
+    })
   ];
 
+  postPatch = ''
+    echo ${finalAttrs.src.rev} > VERSION
+    cd client
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -68,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     spice-protocol
     expat
     libbfd
-    nettle
+    nettle_4
     fontconfig
     libffi
     nanosvg
@@ -107,11 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!pulseSupport) [ "-DENABLE_PULSEAUDIO=no" ]
   ++ lib.optionals (!pipewireSupport) [ "-DENABLE_PIPEWIRE=no" ];
 
-  postUnpack = ''
-    echo ${finalAttrs.src.rev} > source/VERSION
-    export sourceRoot="source/client"
-  '';
-
   postInstall = ''
     mkdir -p $out/share/pixmaps
     cp $src/resources/lg-logo.png $out/share/pixmaps
