From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] vmmlib: fix darwin build
Date: Sun, 28 Aug 2016 19:42:47 +0000
Message-ID: <18063.patch.cdafb57a62c5@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063/commits/cdafb57a62c572788fc6a72b125246cc7864bffd
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- needs other inputs
---
 pkgs/development/libraries/vmmlib/default.nix | 13 ++++++++++---
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/vmmlib/default.nix b/pkgs/development/libraries/vmmlib/default.nix
index 3a7f8770e6c7..70a778bd9fdc 100644
--- a/pkgs/development/libraries/vmmlib/default.nix
+++ b/pkgs/development/libraries/vmmlib/default.nix
@@ -1,9 +1,11 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, blas }:
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, blas
+, Accelerate ? null, CoreGraphics ? null }:
 
 stdenv.mkDerivation rec {
   version = "1.6.2";
   name = "vmmlib-${version}";
-  buildInputs = [ stdenv pkgconfig cmake boost blas ];
+  buildInputs = [ stdenv pkgconfig cmake boost blas ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [ Accelerate CoreGraphics ];
 
   src = fetchFromGitHub {
     owner = "VMML";
@@ -16,9 +18,14 @@ stdenv.mkDerivation rec {
 		./disable-cpack.patch   #disable the need of cpack/rpm
 	    ];
   
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "gcc" "cc"
+  '';
+
   enableParallelBuilding = true;
 
-  doCheck = true;
+  doCheck = !stdenv.isDarwin;
 
   checkTarget = "test";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8aaec0f005a..4c94276617e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7169,7 +7169,9 @@ in
 
   eigen2 = callPackage ../development/libraries/eigen/2.0.nix {};
 
-  vmmlib = callPackage ../development/libraries/vmmlib {};
+  vmmlib = callPackage ../development/libraries/vmmlib {
+    inherit (darwin.apple_sdk.frameworks) Accelerate CoreGraphics;
+  };
 
   enchant = callPackage ../development/libraries/enchant { };
 
