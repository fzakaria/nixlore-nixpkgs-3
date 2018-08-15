From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "urbit: 0.4.5 -> 0.6.0"
Date: Wed, 15 Aug 2018 13:28:07 +0000
Message-ID: <45069.patch.2fecd10d4677@nixpkgs.nixlore.dev>
In-Reply-To: <45069@nixpkgs.nixlore.dev>
References: <45069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45069/commits/2fecd10d4677ec4d6c96dc55d3d2e46ee38fead7
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 37 ++++++++++++-------------------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index bfa50659de6c..125df39ae8a6 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,35 +1,20 @@
-{ stdenv, fetchFromGitHub, curl, gcc, gmp, libsigsegv, libtool, libuv, ncurses,
-  openssl, perl, python2, ragel, re2c, zlib,
-  pkgconfig, meson, ninja
-}:
+{ stdenv, fetchFromGitHub, gcc, gmp, libsigsegv, openssl, automake, autoconf, ragel,
+  cmake, re2c, libtool, ncurses, perl, zlib, python2, curl }:
 
 stdenv.mkDerivation rec {
   name = "urbit-${version}";
-  version = "0.6.0";
+  version = "0.4.5";
 
   src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
-    rev = "urbit-${version}";
-    sha256 = "158mz6c6y5z1b6piid8hvrl5mcqh8q1ny185gz51jayia51azmgs";
-    fetchSubmodules = true;
+    rev = "v${version}";
+    sha256 = "1zgxgqbz74nsgfyrvsnjj6xxpb64mrnby7bb5qy733sy04gmzgik";
   };
 
-  nativeBuildInputs = [ pkgconfig meson ninja ];
   buildInputs = with stdenv.lib; [
-    curl
-    gcc
-    gmp
-    libsigsegv
-    libtool
-    libuv
-    ncurses
-    openssl
-    perl
-    python2
-    ragel
-    re2c
-    zlib
+    gcc gmp libsigsegv openssl automake autoconf ragel cmake re2c libtool
+    ncurses perl zlib python2 curl
   ];
 
   # uses 'readdir_r' deprecated by glibc 2.24
@@ -40,9 +25,11 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
-    mkdir -p "$out/bin"
-    meson . "$out/bin" --buildtype=release
-    ninja -C "$out/bin"
+    sed -i 's/-lcurses/-lncurses/' Makefile
+    mkdir -p $out
+    cp -r . $out/
+    cd $out
+    make
   '';
 
   installPhase = ''
