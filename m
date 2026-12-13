From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-lc: reorder mkDerivation attributes
Date: Sun, 13 Dec 2026 01:29:57 +0000
Message-ID: <601628.patch.d806b864a14b@nixpkgs.nixlore.dev>
In-Reply-To: <601628@nixpkgs.nixlore.dev>
References: <601628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601628/commits/d806b864a14bcac5551c1d826b0e37d4a3ad8141
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

purely subjective preference stuff, but as the maintainer, this general
ordering makes *far* more sense to me.
---
 pkgs/by-name/aw/aws-lc/package.nix | 55 ++++++++++++++----------------
 1 file changed, 25 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index dc75ed3cdb94..a9f1126e141b 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -51,14 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
   version = "5.16.0";
 
-  patches = [
-    ./fix-dynamic-loading-test.patch
-    ./fix-openssl-shim-symlinks.patch
-  ];
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lc";
@@ -66,31 +58,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RzaQpDHo4LGvOcV6DOmAJxuMZKyMA1FFHLT6QTSIHqU=";
   };
 
-  outputs = [
-    "out"
-    "bin"
-    "dev"
-  ];
-
-  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
-
-  depsBuildBuild = [ go ];
-  nativeBuildInputs = [
-    writableTmpDirAsHomeHook
-    cmake
-    ninja
-    perl
-  ]
-  ++ lib.optionals withRustBindings [
-    rust-bindgen
-  ];
-
   goDeps =
     (buildGoModule {
       inherit (finalAttrs) pname version src;
       vendorHash = "sha256-495bUr3Cuo7kuhuNLMVhrVg9NXTAXyFmnXRmBrCHovA=";
     }).goModules;
 
+  patches = [
+    ./fix-dynamic-loading-test.patch
+    ./fix-openssl-shim-symlinks.patch
+  ];
+
   # it seems that ENABLE_DIST_PKG rejects apple because of symbol versioning,
   # but we disable symbol versioning ourselves.
   postPatch = ''
@@ -100,6 +78,22 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "if(NOT UNIX OR APPLE)" "if(NOT UNIX)"
   '';
 
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
+  strictDeps = true;
+  depsBuildBuild = [ go ];
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    cmake
+    ninja
+    perl
+  ]
+  ++ lib.optionals withRustBindings [ rust-bindgen ];
+
   preConfigure = ''
     ln -s ${finalAttrs.goDeps} vendor
   '';
@@ -136,7 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
+  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
+
   __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
 
   passthru = {
     tests = {
@@ -163,9 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
         isc
       ];
     mainProgram = "aws-lc-bssl";
-    maintainers = with lib.maintainers; [
-      whispersofthedawn
-    ];
+    maintainers = with lib.maintainers; [ whispersofthedawn ];
     pkgConfigModules = [
       "aws-lc"
       "libcrypto-awslc"
