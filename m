From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vsmartcard-vpcd: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:57:21 +0000
Message-ID: <605554.patch.cd85aac644e9@nixpkgs.nixlore.dev>
In-Reply-To: <605554@nixpkgs.nixlore.dev>
References: <605554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605554/commits/cd85aac644e91556efafe0247c1d6dda3c7172cb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/vs/vsmartcard-vpcd/package.nix | 30 ++++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
index b85ec94a6ac3..3c5a171da416 100644
--- a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
+++ b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
@@ -12,6 +12,17 @@
   help2man,
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    pp: with pp; [
+      pyscard
+      pycrypto
+      pbkdf2
+      pillow
+      gnureadline
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vsmartcard-vpcd";
   version = "0.10";
@@ -25,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/virtualsmartcard";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     libtool
@@ -36,18 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     pcsclite
     qrencode
-    (python3.withPackages (
-      pp: with pp; [
-        pyscard
-        pycrypto
-        pbkdf2
-        pillow
-        gnureadline
-      ]
-    ))
+    pythonEnv
   ];
 
-  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--enable-infoplist";
+  configureFlags = [
+    # Interpreter of vicc
+    "PYTHON=${pythonEnv}/bin/python"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-infoplist";
 
   postFixup = ''
     wrapPythonPrograms
