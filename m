From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] cmake: reserve space for Swift install names on Darwin
Date: Sun, 27 Dec 2026 04:26:12 +0000
Message-ID: <607904.patch.2a529e3efdcc@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/2a529e3efdcc0c184c821f32d35d33c625247d4d
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 39110918fb8e..2880052aba62 100644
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
