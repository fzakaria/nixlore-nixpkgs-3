From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] better handling of the sed command in pythonPackages.pillow
Date: Thu, 08 Jan 2015 21:09:18 +0000
Message-ID: <5648.patch.a279fafa161b@nixpkgs.nixlore.dev>
In-Reply-To: <5648@nixpkgs.nixlore.dev>
References: <5648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5648/commits/a279fafa161b32fa5f0e9aa009a4818b4d2c8060
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages-generated.nix | 10 +++++-----
 pkgs/top-level/python-packages.json          | 12 ++++++------
 pkgs/top-level/python-packages.nix           |  8 ++++----
 3 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/top-level/python-packages-generated.nix b/pkgs/top-level/python-packages-generated.nix
index ee38eacb23bd..9f23eb1de90c 100644
--- a/pkgs/top-level/python-packages-generated.nix
+++ b/pkgs/top-level/python-packages-generated.nix
@@ -4194,11 +4194,11 @@ in
     propagatedBuildInputs = [  ];
     configurePhase = ''
       sed -i "setup.py" \
-          -e 's|^FREETYPE_ROOT =.*$|FREETYPE_ROOT = _lib_include("${pkgs.freetype}")|g ;
-              s|^JPEG_ROOT =.*$|JPEG_ROOT = _lib_include("${pkgs.libjpeg}")|g ;
-              s|^ZLIB_ROOT =.*$|ZLIB_ROOT = _lib_include("${pkgs.zlib}")|g ;
-              s|^LCMS_ROOT =.*$|LCMS_ROOT = _lib_include("${pkgs.libwebp}")|g ;
-              s|^TIFF_ROOT =.*$|TIFF_ROOT = _lib_include("${pkgs.libtiff}")|g ;
+          -e 's|^FREETYPE_ROOT\s*=.*$|FREETYPE_ROOT = _lib_include("${pkgs.freetype}")|g ;
+              s|^JPEG_ROOT\s*=.*$|JPEG_ROOT = _lib_include("${pkgs.libjpeg}")|g ;
+              s|^ZLIB_ROOT\s*=.*$|ZLIB_ROOT = _lib_include("${pkgs.zlib}")|g ;
+              s|^LCMS_ROOT\s*=.*$|LCMS_ROOT = _lib_include("${pkgs.libwebp}")|g ;
+              s|^TIFF_ROOT\s*=.*$|TIFF_ROOT = _lib_include("${pkgs.libtiff}")|g ;
               s|^TCL_ROOT\s*=.*$|TCL_ROOT = _lib_include("${pkgs.tcl}")|g ;
               s|/Library/Frameworks||g ;
               s|/System/Library/Frameworks||g ;'
diff --git a/pkgs/top-level/python-packages.json b/pkgs/top-level/python-packages.json
index 77534981b572..62799a2aaa04 100644
--- a/pkgs/top-level/python-packages.json
+++ b/pkgs/top-level/python-packages.json
@@ -119,12 +119,12 @@
         ],
         "configurePhase": [
           "sed -i \"setup.py\" \\",
-          "    -e 's|^FREETYPE_ROOT =.*$|FREETYPE_ROOT = _lib_include(\"${pkgs.freetype}\")|g ;",
-          "        s|^JPEG_ROOT =.*$|JPEG_ROOT = _lib_include(\"${pkgs.libjpeg}\")|g ;",
-          "        s|^ZLIB_ROOT =.*$|ZLIB_ROOT = _lib_include(\"${pkgs.zlib}\")|g ;",
-          "        s|^LCMS_ROOT =.*$|LCMS_ROOT = _lib_include(\"${pkgs.libwebp}\")|g ;",
-          "        s|^TIFF_ROOT =.*$|TIFF_ROOT = _lib_include(\"${pkgs.libtiff}\")|g ;",
-          "        s|^TCL_ROOT\s*=.*$|TCL_ROOT = _lib_include(\"${pkgs.tcl}\")|g ;",
+          "    -e 's|^FREETYPE_ROOT\\s*=.*$|FREETYPE_ROOT = _lib_include(\"${pkgs.freetype}\")|g ;",
+          "        s|^JPEG_ROOT\\s*=.*$|JPEG_ROOT = _lib_include(\"${pkgs.libjpeg}\")|g ;",
+          "        s|^ZLIB_ROOT\\s*=.*$|ZLIB_ROOT = _lib_include(\"${pkgs.zlib}\")|g ;",
+          "        s|^LCMS_ROOT\\s*=.*$|LCMS_ROOT = _lib_include(\"${pkgs.libwebp}\")|g ;",
+          "        s|^TIFF_ROOT\\s*=.*$|TIFF_ROOT = _lib_include(\"${pkgs.libtiff}\")|g ;",
+          "        s|^TCL_ROOT\\s*=.*$|TCL_ROOT = _lib_include(\"${pkgs.tcl}\")|g ;",
           "        s|/Library/Frameworks||g ;",
           "        s|/System/Library/Frameworks||g ;'"
         ]
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd2084a6d706..8f573cf2899f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7021,10 +7021,10 @@ let
     preConfigure = ''
       sed -i "setup.py" \
           -e 's|^FREETYPE_ROOT\s*=.*$|FREETYPE_ROOT = _lib_include("${pkgs.freetype}")|g ;
-              s|^JPEG_ROOT\s* =.*$|JPEG_ROOT = _lib_include("${pkgs.libjpeg}")|g ;
-              s|^ZLIB_ROOT\s* =.*$|ZLIB_ROOT = _lib_include("${pkgs.zlib}")|g ;
-              s|^LCMS_ROOT\s* =.*$|LCMS_ROOT = _lib_include("${pkgs.libwebp}")|g ;
-              s|^TIFF_ROOT\s* =.*$|TIFF_ROOT = _lib_include("${pkgs.libtiff}")|g ;
+              s|^JPEG_ROOT\s*=.*$|JPEG_ROOT = _lib_include("${pkgs.libjpeg}")|g ;
+              s|^ZLIB_ROOT\s*=.*$|ZLIB_ROOT = _lib_include("${pkgs.zlib}")|g ;
+              s|^LCMS_ROOT\s*=.*$|LCMS_ROOT = _lib_include("${pkgs.libwebp}")|g ;
+              s|^TIFF_ROOT\s*=.*$|TIFF_ROOT = _lib_include("${pkgs.libtiff}")|g ;
               s|^TCL_ROOT\s*=.*$|TCL_ROOT = _lib_include("${pkgs.tcl}")|g ;
               s|/Library/Frameworks||g ;
               s|/System/Library/Frameworks||g ;'
