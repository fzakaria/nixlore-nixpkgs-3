From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.python3-sipsimple: 5.6.2 -> 5.7.2
Date: Mon, 21 Dec 2026 09:03:07 +0000
Message-ID: <605391.patch.2c45839caf32@nixpkgs.nixlore.dev>
In-Reply-To: <605391@nixpkgs.nixlore.dev>
References: <605391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605391/commits/2c45839caf327d1ee94bc6aa168026e95b85b811
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: `DeepSeek V4.1 Flash 1214`
---
 .../python3-sipsimple/default.nix             | 61 +++++++++++++------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
index e8007b4b5911..853d6280549b 100644
--- a/pkgs/development/python-modules/python3-sipsimple/default.nix
+++ b/pkgs/development/python-modules/python3-sipsimple/default.nix
@@ -1,13 +1,17 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchurl,
   nix-update-script,
-  fetchpatch2,
-  cython_3_2,
-  setuptools,
+
+  # build-time
+  pkg-config,
+
+  # run-time
   alsa-lib,
+  bcg729,
   ffmpeg_7,
   libopus,
   libuuid,
@@ -15,10 +19,25 @@
   libvpx,
   opencore-amr,
   openssl,
-  pkg-config,
   sqlite,
   x264,
+  glib,
+  pipewire,
+
+  # build-system
+  cython_3_2,
+  setuptools,
+
+  # dependencies
+  dateutils,
+  dnspython,
+  lxml,
   python3-application,
+  python3-eventlib,
+  python3-gnutls,
+  python3-msrplib,
+  python3-xcaplib,
+  twisted,
 }:
 let
   applyPatchesWhenAvailable =
@@ -32,25 +51,16 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "python3-sipsimple";
-  version = "5.6.2";
+  version = "5.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-sipsimple";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-VNlIrij9MVVIYClt20+jBjGNSAWcUP87NgEJOGM+/Xo=";
+    hash = "sha256-EeHyIbKBa25jh2DXQudtZRHb5upEeXxG8SbqMiqhxok=";
   };
 
-  # TODO: remove on next release
-  patches = lib.optionals (lib.compareVersions finalAttrs.version "5.6.3" == -1) [
-    (fetchpatch2 {
-      name = "make-build-work-without-G729-headers.patch";
-      url = "https://github.com/AGProjects/python3-sipsimple/commit/99ffc170136b92c2b6989f1f33ae6b15dc1d44a3.patch?full_index=1";
-      hash = "sha256-emfRPQO+g5W6gsrnBNsAQNhCx0Xbep+eFjl1bcAQ9XM=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace get_dependencies.sh \
       --replace-fail 'sudo apt' 'echo Skipping sudo apt'
@@ -66,6 +76,8 @@ buildPythonPackage (finalAttrs: {
     "-Wno-error=int-conversion"
   ];
 
+  env.SIPSIMPLE_BCG729_PATH = lib.getDev bcg729;
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -77,6 +89,7 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     alsa-lib
+    bcg729
     ffmpeg_7
     libopus
     libuuid
@@ -86,10 +99,22 @@ buildPythonPackage (finalAttrs: {
     openssl
     sqlite
     x264
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib
+    pipewire
   ];
 
   dependencies = [
+    dateutils
+    dnspython
+    lxml
     python3-application
+    python3-eventlib
+    python3-gnutls
+    python3-msrplib
+    python3-xcaplib
+    twisted
   ];
 
   preConfigure = ''
@@ -118,9 +143,9 @@ buildPythonPackage (finalAttrs: {
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
-        "--version=branch"
-        # "--version-regex"
-        # "^release-(.*)$"
+        # "--version=branch"
+        "--version-regex"
+        "^release-(.*)$"
       ];
     };
     extDeps = {
