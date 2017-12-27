From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] transfig: 3.2.4 -> 3.2.6a; executable is now named "xfig"
Date: Wed, 27 Dec 2017 23:39:20 +0000
Message-ID: <33120.patch.89f90180d335@nixpkgs.nixlore.dev>
In-Reply-To: <33120@nixpkgs.nixlore.dev>
References: <33120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33120/commits/89f90180d33584f19d13e10d60911217bc250bfa
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/transfig/default.nix | 61 ++++--------------------
 1 file changed, 8 insertions(+), 53 deletions(-)

diff --git a/pkgs/tools/graphics/transfig/default.nix b/pkgs/tools/graphics/transfig/default.nix
index cb3f0edff0f8..e217d012b8c7 100644
--- a/pkgs/tools/graphics/transfig/default.nix
+++ b/pkgs/tools/graphics/transfig/default.nix
@@ -1,61 +1,16 @@
-{stdenv, fetchurl, zlib, libjpeg, libpng, imake}:
+{ stdenv, fetchurl, zlib, libjpeg, libpng, xorg, Xaw3d }:
 
 stdenv.mkDerivation rec {
-  name = "transfig-3.2.4";
+  name = "transfig-3.2.6a";
   src = fetchurl {
-    url = ftp://ftp.tex.ac.uk/pub/archive/graphics/transfig/transfig.3.2.4.tar.gz;
-    sha256 = "0429snhp5acbz61pvblwlrwv8nxr6gf12p37f9xxwrkqv4ir7dd4";
+    url = https://sourceforge.net/projects/mcj/files/xfig-3.2.6a.tar.xz;
+    sha256 = "0z1636w27hvgjpq98z40k8h535b4x2xr2whkvr7bibaa89fynym8";
   };
 
-  buildInputs = [zlib libjpeg libpng imake];
-
-  patches = [
-    ./patch-fig2dev-dev-Imakefile
-    ./patch-fig2dev-Imakefile
-    ./patch-transfig-Imakefile
-    ./patch-fig2dev-fig2dev.h
-    ./patch-fig2dev-dev-gensvg.c
-  ];
-
-  patchPhase = ''
-    runHook prePatch
-
-    configureImakefiles() {
-        local sedcmd=$1
-
-        sed "$sedcmd" fig2dev/Imakefile > tmpsed
-        cp tmpsed fig2dev/Imakefile
-
-        sed "$sedcmd" fig2dev/dev/Imakefile > tmpsed
-        cp tmpsed fig2dev/dev/Imakefile
-
-        sed "$sedcmd" transfig/Imakefile > tmpsed
-        cp tmpsed transfig/Imakefile
-    }
-
-    for i in $patches; do
-        header "applying patch $i" 3
-        patch -p0 < $i
-        stopNest
-    done
-
-    configureImakefiles "s:__PREFIX_PNG:${libpng}:"
-    configureImakefiles "s:__PREFIX:$out:"
-
-    runHook postPatch
-  '';
-
-  preBuild = ''
-    xmkmf
-    make Makefiles
-  '';
-
-  makeFlags = [ "CC=cc" ];
-
-  preInstall = ''
-    mkdir -p $out
-    mkdir -p $out/lib
-  '';
+  buildInputs = with xorg;
+    [ zlib libjpeg libpng Xaw3d
+      libX11 libXau libXaw libXext libXft libXmu libXpm libXt
+];
 
   hardeningDisable = [ "format" ];
 
