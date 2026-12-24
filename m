From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mtr: modernize
Date: Thu, 24 Dec 2026 15:48:06 +0000
Message-ID: <606959.patch.e94021462d20@nixpkgs.nixlore.dev>
In-Reply-To: <606959@nixpkgs.nixlore.dev>
References: <606959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606959/commits/e94021462d20cb84489d5819b33077b99d2443ce
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtr/package.nix | 40 ++++++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mt/mtr/package.nix b/pkgs/by-name/mt/mtr/package.nix
index 454c72ec9276..7db06af9724d 100644
--- a/pkgs/by-name/mt/mtr/package.nix
+++ b/pkgs/by-name/mt/mtr/package.nix
@@ -1,26 +1,30 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
   fetchpatch2,
   autoreconfHook,
-  pkg-config,
+  gtk3,
+  jansson,
   libcap,
   ncurses,
-  jansson,
+  pkg-config,
+  versionCheckHook,
   withGtk ? false,
-  gtk3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mtr${lib.optionalString withGtk "-gui"}";
   version = "0.97";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "traviscross";
     repo = "mtr";
-    rev = "v${version}";
-    sha256 = "sha256-WTrghvHOaysXzJxqllhq/G9+rIsVIXznwtP0UodXQiw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WTrghvHOaysXzJxqllhq/G9+rIsVIXznwtP0UodXQiw=";
   };
 
   patches = [
@@ -33,16 +37,18 @@ stdenv.mkDerivation rec {
 
   # we need this before autoreconfHook does its thing
   postPatch = ''
-    echo ${version} > .tarball-version
+    echo ${finalAttrs.version} > .tarball-version
   '';
 
   # and this after autoreconfHook has generated Makefile.in
   preConfigure = ''
     substituteInPlace Makefile.in \
-      --replace ' install-exec-hook' ""
+      --replace-fail ' install-exec-hook' ""
   '';
 
-  configureFlags = lib.optional (!withGtk) "--without-gtk";
+  configureFlags = [
+    (lib.withFeature withGtk "gtk")
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
@@ -53,8 +59,12 @@ stdenv.mkDerivation rec {
     ncurses
     jansson
   ]
-  ++ lib.optional withGtk gtk3
-  ++ lib.optional stdenv.hostPlatform.isLinux libcap;
+  ++ lib.optionals withGtk [
+    gtk3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap
+  ];
 
   enableParallelBuilding = true;
 
@@ -63,9 +73,13 @@ stdenv.mkDerivation rec {
     "man"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Network diagnostics tool";
     homepage = "https://www.bitwizard.nl/mtr/";
+    changelog = "https://github.com/traviscross/mtr/blob/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       koral
@@ -76,4 +90,4 @@ stdenv.mkDerivation rec {
     mainProgram = "mtr";
     platforms = lib.platforms.unix;
   };
-}
+})
