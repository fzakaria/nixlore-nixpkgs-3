From: "Anders Riutta" <git@andersriutta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add support for macOS
Date: Wed, 20 Dec 2017 01:47:53 +0000
Message-ID: <32879.patch.6113b56902a0@nixpkgs.nixlore.dev>
In-Reply-To: <32879@nixpkgs.nixlore.dev>
References: <32879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32879/commits/6113b56902a09aa88312752b6276bd046777829e
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/community.nix | 55 +++++++++++++++++--
 1 file changed, 49 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index acf37f699b38..0381e96fd6d6 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -1,6 +1,21 @@
-{ stdenv, fetchFromGitHub, fetchpatch,
-  cmake, libgcrypt, zlib, libmicrohttpd, libXtst, qtbase, qttools, libgpgerror, glibcLocales, libyubikey, yubikey-personalization, libXi, qtx11extras
-, withKeePassHTTP ? true
+{ stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  libgcrypt,
+  zlib,
+  libmicrohttpd,
+  libXtst,
+  qtbase,
+  qttools,
+  libgpgerror,
+  glibcLocales,
+  libyubikey,
+  yubikey-personalization,
+  libXi,
+  qtx11extras,
+  clang,
+  withKeePassHTTP ? true
 }:
 
 with stdenv.lib;
@@ -20,7 +35,20 @@ stdenv.mkDerivation rec {
     "-DWITH_GUI_TESTS=ON"
     "-DWITH_XC_AUTOTYPE=ON"
     "-DWITH_XC_YUBIKEY=ON"
-  ] ++ (optional withKeePassHTTP "-DWITH_XC_HTTP=ON");
+  ]
+  ++ stdenv.lib.optionals stdenv.isDarwin [
+    "-DCMAKE_OSX_ARCHITECTURES=x86_64"
+    "-DCMAKE_CXX_STANDARD_COMPUTED_DEFAULT=14"
+    # We need to trick cmake into thinking the CXX_Compiler is AppleClang 6+.
+    # If cmake thinks it's Clang 4.0.1, it'll throw the following error:
+    # No known features for CXX compiler "Clang" version 4.0.1.
+    "-DCMAKE_CXX_COMPILER_ID='AppleClang'"
+    "-DCMAKE_CXX_COMPILER_VERSION='9.0.0.9000039'"
+    "-DCMAKE_PREFIX_PATH=${qtbase.dev}/lib/cmake"
+    "-DQT_BINARY_DIR=${qttools.bin}/bin"
+    "-DWITH_APP_BUNDLE=OFF"
+  ]
+  ++ (optional withKeePassHTTP "-DWITH_XC_HTTP=ON");
 
   doCheck = true;
   checkPhase = ''
@@ -28,13 +56,28 @@ stdenv.mkDerivation rec {
     make test ARGS+="-E testgui --output-on-failure"
   '';
 
-  buildInputs = [ cmake libgcrypt zlib qtbase qttools libXtst libmicrohttpd libgpgerror glibcLocales libyubikey yubikey-personalization libXi qtx11extras ];
+  buildInputs = [
+    cmake
+    libgcrypt
+    zlib
+    qtbase
+    qttools
+    libXtst
+    libmicrohttpd
+    libgpgerror
+    glibcLocales
+    libyubikey
+    yubikey-personalization
+    libXi
+    qtx11extras
+  ]
+  ++ stdenv.lib.optionals stdenv.isDarwin [ clang ];
 
   meta = {
     description = "Fork of the keepassX password-manager with additional http-interface to allow browser-integration an use with plugins such as PasslFox (https://github.com/pfn/passifox). See also keepassX2.";
     homepage = https://github.com/keepassxreboot/keepassxc;
     license = stdenv.lib.licenses.gpl2;
     maintainers = with stdenv.lib.maintainers; [ s1lvester jonafato ];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
