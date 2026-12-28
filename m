From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] soundtouch: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 28 Dec 2026 03:20:45 +0000
Message-ID: <608326.patch.d1f1f627138c@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/d1f1f627138c37c123b84c5ba2b7fbbcb44b3af7
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032045.ncIgoXoD6alUU4ceF93_qHX-jl9NegH9dNRDg-4pcEU@z>

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/so/soundtouch/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/so/soundtouch/package.nix b/pkgs/by-name/so/soundtouch/package.nix
index 5042f9087517..2dc1d531e644 100644
--- a/pkgs/by-name/so/soundtouch/package.nix
+++ b/pkgs/by-name/so/soundtouch/package.nix
@@ -2,9 +2,8 @@
   stdenv,
   lib,
   fetchFromCodeberg,
-  autoconf,
-  automake,
-  libtool,
+  autoreconfHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,20 +13,25 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromCodeberg {
     owner = "soundtouch";
     repo = "soundtouch";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-srSeFykj6jxAO2OaFCgA8J7SbD2REOKtRp3V17bCFQI=";
   };
 
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-  ];
+  # Upstream forgot to bump the version for 2.4.1
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'AC_INIT([SoundTouch],[2.4.0]' 'AC_INIT([SoundTouch],[${finalAttrs.version}]'
+  '';
 
-  preConfigure = "./bootstrap";
+  nativeBuildInputs = [ autoreconfHook ];
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Program and library for changing the tempo, pitch and playback rate of audio";
     homepage = "https://www.surina.net/soundtouch/";
@@ -35,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     mainProgram = "soundstretch";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "soundtouch" ];
   };
 })
