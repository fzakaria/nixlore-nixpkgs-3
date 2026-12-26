From: "udf" <tabhooked@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gifski: 1.34.0 -> 1.34.0-unstable-2026-06-17
Date: Sat, 26 Dec 2026 21:08:07 +0000
Message-ID: <607770.patch.5475e1197043@nixpkgs.nixlore.dev>
In-Reply-To: <607770@nixpkgs.nixlore.dev>
References: <607770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607770/commits/5475e1197043bd3e55bd6624e43889efd339c8fe
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1.34.0 release (2025-07-13) fails to build against the current
ffmpeg_6 (6.1.7) because its ffmpeg rust crate bindings are outdated.
Move to the newest upstream revision, which builds against ffmpeg_8.

The two test patches for ImageOptim/gifski#364 are dropped since their
fixes are included in this revision.
Also add myself as a maintainer, seeing as the package doesn't have one.
---
 pkgs/by-name/gi/gifski/package.nix | 42 ++++++------------------------
 1 file changed, 8 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/gi/gifski/package.nix b/pkgs/by-name/gi/gifski/package.nix
index 004ba518d5eb..500ed2741d9e 100644
--- a/pkgs/by-name/gi/gifski/package.nix
+++ b/pkgs/by-name/gi/gifski/package.nix
@@ -2,38 +2,22 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
-  ffmpeg_6,
+  ffmpeg_8,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gifski";
-  version = "1.34.0";
+  version = "1.34.0-unstable-2026-06-17";
 
   src = fetchFromGitHub {
     owner = "ImageOptim";
     repo = "gifski";
-    rev = finalAttrs.version;
-    hash = "sha256-8EAC8YH3AIbvYdTL7HtqTL7WqztzCwvDwIVkhiqvtrQ=";
+    rev = "61ac230f65374c70f238cb35f9247cd22b4672f1";
+    hash = "sha256-6BvLU9Hbrfhep/SAstPqP4yOXDZa2yxBLYn4aWbqcWE=";
   };
 
-  cargoHash = "sha256-ZppSO3TyZBbNhG+YW71+C9kMu7ok2+kbnnCRbAKsbfs=";
-
-  patches = [
-    # The `errors` test depends on thread scheduling and fails on aarch64-darwin
-    # https://github.com/ImageOptim/gifski/issues/364
-    (fetchpatch {
-      name = "verbose-assert.patch";
-      url = "https://github.com/ImageOptim/gifski/commit/cab11b8b5bc5d8cb13e036da6918ff8de74a37f5.patch";
-      hash = "sha256-1KT6awc3jjtUQVmkOEhdbVGl5nz6OLSTIUbGbeLcDNo=";
-    })
-    (fetchpatch {
-      name = "fix-errors-test.patch";
-      url = "https://github.com/ImageOptim/gifski/commit/5d78be28ad2e188da2f1509c389d2733da174366.patch";
-      hash = "sha256-i3j3otZ+2HKSggGAor0k+6F4YzjR9asUN/9ivOdI2vg=";
-    })
-  ];
+  cargoHash = "sha256-vaNVZXkgYHLzz/p3nMH0zQZYuF9y3+3vgwjyxHathq0=";
 
   nativeBuildInputs = [
     pkg-config
@@ -41,27 +25,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg_6
+    ffmpeg_8
   ];
 
   buildFeatures = [ "video" ];
 
-  # When the default checkType of release is used, we get the following error:
-  #
-  #   error: the crate `gifski` is compiled with the panic strategy `abort` which
-  #   is incompatible with this crate's strategy of `unwind`
-  #
-  # It looks like https://github.com/rust-lang/cargo/issues/6313, which does not
-  # outline a solution.
-  #
-  checkType = "debug";
-
   meta = {
     description = "GIF encoder based on libimagequant (pngquant)";
     homepage = "https://gif.ski/";
-    changelog = "https://github.com/ImageOptim/gifski/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/ImageOptim/gifski/commit/${finalAttrs.src.rev}";
     license = lib.licenses.agpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ udf ];
     mainProgram = "gifski";
   };
 })
