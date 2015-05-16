From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: update to 0.1.1
Date: Sat, 16 May 2015 20:33:42 +0000
Message-ID: <7858.patch.60dfdb326f62@nixpkgs.nixlore.dev>
In-Reply-To: <7858@nixpkgs.nixlore.dev>
References: <7858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7858/commits/60dfdb326f6221c31073052c02c0d43959c291bd
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/zeal/default.nix | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
index 6b8399a8b3f4..7bc1b9fa1fdd 100644
--- a/pkgs/data/documentation/zeal/default.nix
+++ b/pkgs/data/documentation/zeal/default.nix
@@ -1,38 +1,26 @@
 { stdenv, fetchFromGitHub, pkgconfig, qt5, libarchive }:
 
 stdenv.mkDerivation rec {
-  version = "20141123";
+  version = "0.1.1";
   name = "zeal-${version}";
 
   src = fetchFromGitHub {
     owner = "zealdocs";
     repo = "zeal";
-    rev = "76405f8387d6a82697faab9630c78f31417d8450";
-    sha256 = "1057py3j2flzxyiks031s0mwm9h82v033iqn5cq8sycmrb3ihj2s";
+    rev = "v${version}";
+    sha256 = "172wf50fq1l5p8hq1irvpwr7ljxkjaby71afrm82jz3ixl6dg2ii";
   };
 
-  buildInputs = [ pkgconfig qt5.base qt5.webkit libarchive ];
+  buildInputs = [ pkgconfig qt5.base qt5.webkit qt5.imageformats libarchive ];
 
-  patchPhase = ''
-    substituteInPlace src/main.cpp \
-      --replace /usr/share/pixmaps/zeal $out/share/pixmaps/zeal
-  '';
-
-  buildPhase = ''
-    qmake PREFIX=$out
-    make
+  configurePhase = ''
+    qmake PREFIX=/
   '';
 
   installPhase = ''
     make INSTALL_ROOT=$out install
   '';
 
-  preFixup = ''
-    mv $out/usr/bin $out/bin
-    mv $out/usr/share $out/share
-    rmdir $out/usr
-  '';
-
   enableParallelBuilding = true;
 
   meta = {
