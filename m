From: "scaroo" <scaroo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: vaapi support, remove useless patches and assert version bounds only once
Date: Wed, 06 Mar 2019 18:28:06 +0000
Message-ID: <56973.patch.fb74cae28e5a@nixpkgs.nixlore.dev>
In-Reply-To: <56973@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973/commits/fb74cae28e5aa65798ccc7709e61605d95f0c338
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't patch libva version check relaxation in, as it is a controlled and known quantity in nix.
Also, simplify chromium version check by using a unique assertion instead of checking it everytime.
---
 .../applications/networking/browsers/chromium/common.nix | 8 +++-----
 .../networking/browsers/chromium/default.nix             | 9 +++++++--
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index d40b3f0cf2a5..0a588a629f27 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -128,7 +128,7 @@ let
       ++ optionals gnomeSupport [ gnome.GConf libgcrypt ]
       ++ optionals cupsSupport [ libgcrypt cups ]
       ++ optional pulseSupport libpulseaudio
-      ++ optional (VAAPISupport && (versionAtLeast version "72")) libva
+      ++ optional VAAPISupport libva
       ++ optional (versionAtLeast version "72") jdk.jre;
 
     patches = optional enableWideVine ./patches/widevine.patch ++ [
@@ -145,11 +145,9 @@ let
       # ++ optional (versionRange "68" "72") ( githubPatch "<patch>" "0000000000000000000000000000000000000000000000000000000000000000" )
     ] ++ optionals (!stdenv.cc.isClang && (versionRange "71" "72")) [
       ( githubPatch "65be571f6ac2f7942b4df9e50b24da517f829eec" "1sqv0aba0mpdi4x4f21zdkxz2cf8ji55ffgbfcr88c5gcg0qn2jh" )
-    ] ++ optionals (VAAPISupport && (versionRange "72" "73")) [
+    ] ++ optionals VAAPISupport [
       ./patches/enable-vaapi-72.patch
-      ./patches/vaapi-relax-the-version-check-for-VA-API-72.patch
       ./patches/enable-mojo-video-decoders-by-default-72.patch
-      ./patches/vaapi-fix-the-VA_CHECK_VERSION-72.patch
     ] ++ optional stdenv.isAarch64
            (if (versionOlder version "71") then
               fetchpatch {
@@ -268,7 +266,7 @@ let
     } // optionalAttrs pulseSupport {
       use_pulseaudio = true;
       link_pulseaudio = true;
-    } // optionalAttrs (VAAPISupport && (versionRange "72" "73")) {
+    } // optionalAttrs VAAPISupport {
       use_vaapi = true;
     } // (extraAttrs.gnFlags or {}));
 
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 70732ce6937c..be52b1c352e3 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -16,6 +16,8 @@
 , VAAPISupport ? false, libva ? null
 }:
 
+assert VAAPISupport -> libva != null;
+
 let
   stdenv_ = if stdenv.isAarch64 then gcc8Stdenv else llvmPackages_7.stdenv;
   llvmPackages_ = if stdenv.isAarch64 then llvmPackages else llvmPackages_7;
@@ -74,7 +76,10 @@ in let
 
   version = chromium.browser.version;
 
-in stdenv.mkDerivation {
+
+in
+  assert VAAPISupport -> stdenv.lib.versionAtLeast version "72";
+  stdenv.mkDerivation {
   name = "chromium${suffix}-${version}";
   inherit version;
 
@@ -94,7 +99,7 @@ in stdenv.mkDerivation {
     browserBinary = "${chromium.browser}/libexec/chromium/chromium";
     getWrapperFlags = plugin: "$(< \"${plugin}/nix-support/wrapper-flags\")";
     libPath = makeLibraryPath (
-      optional (versionAtLeast version "72" && VAAPISupport) libva
+      optional VAAPISupport libva
     );
   in ''
     mkdir -p "$out/bin"
