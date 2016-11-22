From: "Matthew Daiter" <matthew@nomoko.camera>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv3: added release option
Date: Tue, 22 Nov 2016 11:11:18 +0000
Message-ID: <20628.patch.e8451c6e4905@nixpkgs.nixlore.dev>
In-Reply-To: <20628@nixpkgs.nixlore.dev>
References: <20628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20628/commits/e8451c6e4905b2911b267a6a67dc35bdf2291c22
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opencv3: modified to enable release or debug mode set
---
 pkgs/development/libraries/opencv/3.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index aa2a1660d6fa..da92d960a753 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -2,6 +2,7 @@
 , zlib
 , enableIpp ? false
 , enableContrib ? false
+, enableRelease ? true
 , enablePython ? false, pythonPackages
 , enableGtk2 ? false, gtk2
 , enableGtk3 ? false, gtk3
@@ -86,6 +87,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DWITH_IPP=${if enableIpp then "ON" else "OFF"}"
+    "-DCMAKE_BUILD_TYPE=${if enableRelease then "RELEASE" else "DEBUG"}"
     (opencvFlag "TIFF" enableTIFF)
     (opencvFlag "JASPER" enableJPEG2K)
     (opencvFlag "WEBP" enableWebP)
