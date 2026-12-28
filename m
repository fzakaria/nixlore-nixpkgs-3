From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake: reserve space for Swift install names on Darwin
Date: Mon, 28 Dec 2026 14:38:28 +0000
Message-ID: <608516.patch.266ea321c076@nixpkgs.nixlore.dev>
In-Reply-To: <608516@nixpkgs.nixlore.dev>
References: <608516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608516/commits/266ea321c076211a66fcf0ec8f317285314dc076
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a529e3efdcc0c184c821f32d35d33c625247d4d)
---
 pkgs/by-name/cm/cmake/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index c57e4297060f..32bf4957cba5 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
   replaceVars,
   buildPackages,
@@ -60,6 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Reserve space for install_name_tool when linking Swift binaries.
+    (fetchpatch {
+      url = "https://github.com/Kitware/CMake/commit/e21ddd46daad4a6d094a0f98ecbc80d551ce1b7e.patch";
+      hash = "sha256-xi9PUr6kIzkmoNK/2hjsw1j3Bqke7gRLeUnNsYDnM3M=";
+    })
+
     # Add NIXPKGS_CMAKE_PREFIX_PATH to cmake which is like CMAKE_PREFIX_PATH
     # except it is not searched for programs
     ./nixpkgs-cmake-prefix-path.patch
