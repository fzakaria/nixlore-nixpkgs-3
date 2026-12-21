From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] medfile: fix build with hdf5 2.x
Date: Mon, 21 Dec 2026 19:08:16 +0000
Message-ID: <605656.patch.bdcd665781e3@nixpkgs.nixlore.dev>
In-Reply-To: <605656@nixpkgs.nixlore.dev>
References: <605656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605656/commits/bdcd665781e31334d8a1239b40a1e1e2a5e59d90
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221190816.nPMghqyflmWtDcFO6aBRf4ArQNzMAT_5dMrpb_VL0H0@z>

---
 pkgs/by-name/me/medfile/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/medfile/package.nix b/pkgs/by-name/me/medfile/package.nix
index a817b94053e8..eff07b768a4b 100644
--- a/pkgs/by-name/me/medfile/package.nix
+++ b/pkgs/by-name/me/medfile/package.nix
@@ -29,7 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    # Upstream version check expects 1.14.x and breaks on 2.x even in compatibility mode despite working perfectly.
+    substituteInPlace config/cmake_files/medMacros.cmake \
+      --replace-fail 'IF (NOT HDF_VERSION_MAJOR_REF EQUAL 1 OR NOT HDF_VERSION_MINOR_REF EQUAL 14 OR NOT HDF_VERSION_RELEASE_REF GREATER_EQUAL 0)' 'IF (FALSE)'
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Some medfile test files #define _a, which
     # breaks system header files that use _a as a function parameter
     substituteInPlace tests/c/*.c \
@@ -44,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ (hdf5.override { apiVersion = "v110"; }) ];
+  buildInputs = [ hdf5 ];
 
   checkPhase = "make test";
 
