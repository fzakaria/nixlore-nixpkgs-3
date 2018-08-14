From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urbit: 0.4.5 -> 0.6.0
Date: Tue, 14 Aug 2018 21:16:57 +0000
Message-ID: <45041.patch.5b567363afa5@nixpkgs.nixlore.dev>
In-Reply-To: <45041@nixpkgs.nixlore.dev>
References: <45041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45041/commits/5b567363afa59e7bf9a5649551ea144f257444c2
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index 125df39ae8a6..bfa50659de6c 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,20 +1,35 @@
-{ stdenv, fetchFromGitHub, gcc, gmp, libsigsegv, openssl, automake, autoconf, ragel,
-  cmake, re2c, libtool, ncurses, perl, zlib, python2, curl }:
+{ stdenv, fetchFromGitHub, curl, gcc, gmp, libsigsegv, libtool, libuv, ncurses,
+  openssl, perl, python2, ragel, re2c, zlib,
+  pkgconfig, meson, ninja
+}:
 
 stdenv.mkDerivation rec {
   name = "urbit-${version}";
-  version = "0.4.5";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
-    rev = "v${version}";
-    sha256 = "1zgxgqbz74nsgfyrvsnjj6xxpb64mrnby7bb5qy733sy04gmzgik";
+    rev = "urbit-${version}";
+    sha256 = "158mz6c6y5z1b6piid8hvrl5mcqh8q1ny185gz51jayia51azmgs";
+    fetchSubmodules = true;
   };
 
+  nativeBuildInputs = [ pkgconfig meson ninja ];
   buildInputs = with stdenv.lib; [
-    gcc gmp libsigsegv openssl automake autoconf ragel cmake re2c libtool
-    ncurses perl zlib python2 curl
+    curl
+    gcc
+    gmp
+    libsigsegv
+    libtool
+    libuv
+    ncurses
+    openssl
+    perl
+    python2
+    ragel
+    re2c
+    zlib
   ];
 
   # uses 'readdir_r' deprecated by glibc 2.24
@@ -25,11 +40,9 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
-    sed -i 's/-lcurses/-lncurses/' Makefile
-    mkdir -p $out
-    cp -r . $out/
-    cd $out
-    make
+    mkdir -p "$out/bin"
+    meson . "$out/bin" --buildtype=release
+    ninja -C "$out/bin"
   '';
 
   installPhase = ''
