From: "Joseph Lukasik" <joseph@jgl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] urbit: 0.4.5 -> 0.6.0
Date: Thu, 19 Jul 2018 06:33:42 +0000
Message-ID: <43799.patch.eea9c9f78c4f@nixpkgs.nixlore.dev>
In-Reply-To: <43799@nixpkgs.nixlore.dev>
References: <43799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43799/commits/eea9c9f78c4f6b0f6d11eb10b8539d61bcf3a27b
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://urbit.org/docs/using/install/
---
 pkgs/misc/urbit/default.nix | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index df13c15562dd..41b5b3b92e6d 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,20 +1,22 @@
-{ stdenv, fetchFromGitHub, gcc, gmp, libsigsegv, openssl, automake, autoconf, ragel,
-  cmake, re2c, libtool, ncurses, perl, zlib, python2, curl }:
+{ autoconf, automake, cmake, curl, fetchFromGitHub, gcc, git, gmp, libsigsegv,
+  libtool, meson, ncurses, ninja, openssl, pkgconfig, python2, ragel, re2c,
+  stdenv, zlib }:
 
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
 
   buildInputs = with stdenv.lib; [
-    gcc gmp libsigsegv openssl automake autoconf ragel cmake re2c libtool
-    ncurses perl zlib python2 curl
+    autoconf automake cmake curl gcc git gmp libsigsegv libtool
+    meson ncurses ninja openssl pkgconfig python2 ragel re2c zlib
   ];
 
   # uses 'readdir_r' deprecated by glibc 2.24
@@ -24,12 +26,16 @@ stdenv.mkDerivation rec {
     :
   '';
 
+  postPatch = ''
+    patchShebangs .
+    substituteInPlace scripts/build --replace 'meson .' 'meson --prefix $out .'
+  '';
+
   buildPhase = ''
-    sed -i 's/-lcurses/-lncurses/' Makefile
-    mkdir -p $out
-    cp -r . $out/
-    cd $out
-    make
+    git init .
+    ./scripts/bootstrap
+    ./scripts/build
+    ninja -C ./build/ install
   '';
 
   installPhase = ''
