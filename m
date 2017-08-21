From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abiword: 3.0.1 -> 3.0.2
Date: Mon, 21 Aug 2017 07:34:34 +0000
Message-ID: <28434.patch.8f13bb076925@nixpkgs.nixlore.dev>
In-Reply-To: <28434@nixpkgs.nixlore.dev>
References: <28434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28434/commits/8f13bb076925292e0a7060d0c75e8bbb7edf6eda
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/abiword/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index 18ece7a74019..f8696bf55108 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, fetchurl, pkgconfig, gtk3, libglade, libgnomecanvas, fribidi
+{ stdenv, fetchurl, fetchpatch, pkgconfig, gtk3, libglade, libgnomecanvas, fribidi
 , libpng, popt, libgsf, enchant, wv, librsvg, bzip2, libjpeg, perl
 , boost, libxslt, goffice, makeWrapper, iconTheme
 }:
 
 stdenv.mkDerivation rec {
   name = "abiword-${version}";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchurl {
     url = "http://www.abisource.org/downloads/abiword/${version}/source/${name}.tar.gz";
-    sha256 = "1ik591rx15nn3n1297cwykl8wvrlgj78i528id9wbidgy3xzd570";
+    sha256 = "08imry821g81apdwym3gcs4nss0l9j5blqk31j5rv602zmcd9gxg";
   };
 
   enableParallelBuilding = true;
@@ -19,6 +19,14 @@ stdenv.mkDerivation rec {
       libgsf enchant wv libjpeg perl boost libxslt goffice makeWrapper iconTheme
     ];
 
+  patches = [
+    (fetchpatch {
+      name = "fix_gcc6_build";
+      url = "https://raw.githubusercontent.com/AbiWord/abiword-flatpak/33a7307aeca303509ed09d09ecc5330401ca4e88/patches/nullptr.patch";
+      sha256 = "05njg60966hyq34xi82kqbzsl5xhmiay38m5hkd1rlwh1nyvx2wx";
+    })
+  ];
+
   postFixup = ''
     wrapProgram "$out/bin/abiword" \
       --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
