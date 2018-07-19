From: "Joseph Lukasik" <joseph@jgl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] urbit: Don't use bootstrap scripts, no buildPhase
Date: Thu, 19 Jul 2018 06:33:43 +0000
Message-ID: <43799.patch.8c673dafaa52@nixpkgs.nixlore.dev>
In-Reply-To: <43799@nixpkgs.nixlore.dev>
References: <43799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43799/commits/8c673dafaa52537c04610a542893d69de0425992
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorporating feedback from https://github.com/nixos/nixpkgs/pull/43799

Also cleaned up some cruft from previous versions that didn't build with Meson/Ninja.
---
 pkgs/misc/urbit/default.nix | 28 ++++++++--------------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index 41b5b3b92e6d..4fa622727241 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,6 +1,5 @@
-{ autoconf, automake, cmake, curl, fetchFromGitHub, gcc, git, gmp, libsigsegv,
-  libtool, meson, ncurses, ninja, openssl, pkgconfig, python2, ragel, re2c,
-  stdenv, zlib }:
+{ curl, fetchFromGitHub, gcc, git, gmp, libsigsegv, meson, ncurses, ninja,
+  openssl, pkgconfig, re2c, stdenv, zlib }:
 
 stdenv.mkDerivation rec {
   name = "urbit-${version}";
@@ -14,33 +13,22 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  nativeBuildInputs = [ pkgconfig ninja meson ];
+
   buildInputs = with stdenv.lib; [
-    autoconf automake cmake curl gcc git gmp libsigsegv libtool
-    meson ncurses ninja openssl pkgconfig python2 ragel re2c zlib
+    curl gcc git gmp libsigsegv ncurses openssl re2c zlib
   ];
 
   # uses 'readdir_r' deprecated by glibc 2.24
   NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
-  configurePhase = ''
-    :
-  '';
-
   postPatch = ''
     patchShebangs .
-    substituteInPlace scripts/build --replace 'meson .' 'meson --prefix $out .'
   '';
 
-  buildPhase = ''
-    git init .
-    ./scripts/bootstrap
-    ./scripts/build
-    ninja -C ./build/ install
-  '';
-
-  installPhase = ''
-    :
-  '';
+  mesonFlags = [
+    "--buildtype=release"
+  ];
 
   meta = with stdenv.lib; {
     description = "An operating function";
