From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaderc: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 14 Dec 2026 22:16:33 +0000
Message-ID: <602516.patch.72baf5ee792c@nixpkgs.nixlore.dev>
In-Reply-To: <602516@nixpkgs.nixlore.dev>
References: <602516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602516/commits/72baf5ee792caf82ca238c9db41250894da44083
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaderc/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shaderc/package.nix b/pkgs/by-name/sh/shaderc/package.nix
index 63fcc8f11e88..653264afd32b 100644
--- a/pkgs/by-name/sh/shaderc/package.nix
+++ b/pkgs/by-name/sh/shaderc/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "google";
     repo = "shaderc";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-OiBv18zxeE/gqY4zOMXTsCdkAEWo9BIehdu/adw0+cE=";
   };
 
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     python3
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
     darwin.autoSignDarwinBinariesHook
   ];
 
@@ -59,11 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
     glslang
   ];
 
+  strictDeps = true;
+
   postInstall = ''
     moveToOutput "lib/*.a" $static
   '';
 
-  cmakeFlags = [ "-DSHADERC_SKIP_TESTS=ON" ];
+  cmakeFlags = [ (lib.cmakeBool "SHADERC_SKIP_TESTS" true) ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -77,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheck = false;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Collection of tools, libraries and tests for shader compilation";
     inherit (finalAttrs.src.meta) homepage;
