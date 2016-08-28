From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] chromaprint: darwin fix
Date: Sun, 28 Aug 2016 19:42:38 +0000
Message-ID: <18063.patch.20b6dd7773d8@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063/commits/20b6dd7773d8649080a90731dc67b2f9561772f5
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/chromaprint/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix                    | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/chromaprint/default.nix b/pkgs/development/libraries/chromaprint/default.nix
index 7c3c776e81b0..fbb1d157d54d 100644
--- a/pkgs/development/libraries/chromaprint/default.nix
+++ b/pkgs/development/libraries/chromaprint/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, cmake, boost, ffmpeg }:
+{ stdenv, fetchurl, cmake, boost, ffmpeg, zlib
+, Accelerate ? null, CoreGraphics ? null }:
 
 stdenv.mkDerivation rec {
   name = "chromaprint-${version}";
@@ -11,7 +12,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ boost ffmpeg ];
+  buildInputs = [ boost ffmpeg zlib ]
+  ++ stdenv.lib.optionals stdenv.isDarwin [ Accelerate CoreGraphics ];
 
   cmakeFlags = [ "-DBUILD_EXAMPLES=ON" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f5115159985..30ec3b57e37f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7005,7 +7005,9 @@ in
 
   chmlib = callPackage ../development/libraries/chmlib { };
 
-  chromaprint = callPackage ../development/libraries/chromaprint { };
+  chromaprint = callPackage ../development/libraries/chromaprint {
+    inherit (darwin.apple_sdk.frameworks) Accelerate CoreGraphics;
+  };
 
   cilaterm = callPackage ../development/libraries/cil-aterm {
     stdenv = overrideInStdenv stdenv [gnumake380];
