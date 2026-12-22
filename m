From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jumpy: use nixpkgs zlib in build script
Date: Tue, 22 Dec 2026 21:32:51 +0000
Message-ID: <606155.patch.34828883241a@nixpkgs.nixlore.dev>
In-Reply-To: <606155@nixpkgs.nixlore.dev>
References: <606155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606155/commits/34828883241a343962eb6fce1c6134c96d79fcb2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jumpy/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
index 8a650ccba845..09af50c855b0 100644
--- a/pkgs/by-name/ju/jumpy/package.nix
+++ b/pkgs/by-name/ju/jumpy/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   rustPlatform,
+  buildPackages,
   fetchFromGitHub,
   fetchpatch2,
   makeWrapper,
   pkg-config,
   zstd,
+  zlib,
   stdenv,
   alsa-lib,
   libxkbcommon,
@@ -39,6 +41,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-2I9s1zH94GRqXGBxZYyXOQwNeYrpV1UhUSKGCs9Ce9Q=";
 
+  # Keeps libz-sys in the build script from building its bundled zlib
+  depsBuildBuild = [
+    buildPackages.stdenv.cc # its setup hook lets the build compiler link zlib
+    pkg-config
+    zlib
+  ];
+
+  # The pkg-config crate uses this for build-platform crates
+  env.HOST_PKG_CONFIG = "pkg-config";
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
