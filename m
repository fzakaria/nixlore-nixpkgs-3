From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] adios2: 2.12.1 -> 2.13.0
Date: Thu, 31 Dec 2026 01:46:28 +0000
Message-ID: <609675.patch.f3b0142b8a1d@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/f3b0142b8a1da44ca79298eff6f1cecff060427e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014628.5m2pcsf9CcSv3OCB6lY7I1MsBiVGVxDi8o3ylU5lbYI@z>

---
 pkgs/by-name/ad/adios2/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 5f65dde8131c..c9b6b6c6ccab 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -12,6 +12,8 @@
   catalyst,
   bzip2,
   c-blosc2,
+  cli11,
+  curl,
   hdf5,
   libfabric,
   libpng,
@@ -52,14 +54,14 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.12.1";
+  version = "2.13.0";
   pname = "adios2";
 
   src = fetchFromGitHub {
     owner = "ornladios";
     repo = "adios2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3jMvVYYO93/Pu7RW2x5mzTRMrZ3oC3IwGrUz2tSqJxQ=";
+    hash = "sha256-KWedm+nNChGMUCBFVJ/AfyH6LX8sR1UyhHwcJrteABc=";
   };
 
   postPatch = ''
@@ -83,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bzip2
     c-blosc2
+    cli11
+    curl
     adios2Packages.catalyst
     adios2Packages.hdf5
     libfabric
@@ -149,6 +153,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ADIOS2_USE_Catalyst" true)
     (lib.cmakeBool "ADIOS2_USE_OpenSSL" true)
     (lib.cmakeBool "ADIOS2_USE_Campaign" true)
+    (lib.cmakeBool "ADIOS2_USE_CURL" true)
+    (lib.cmakeBool "ADIOS2_USE_Derived_Variable" true)
     (lib.cmakeBool "ADIOS2_USE_AWSSDK" false)
 
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
