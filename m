From: "Grant Wu" <grantwwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] \o/ it builds
Date: Wed, 09 Aug 2017 05:34:33 +0000
Message-ID: <28058.patch.5db062dc0432@nixpkgs.nixlore.dev>
In-Reply-To: <28058@nixpkgs.nixlore.dev>
References: <28058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28058/commits/5db062dc04323698c0421255c050ba4b2f38c5c8
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/p2p/libtorrent/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/p2p/libtorrent/default.nix b/pkgs/tools/networking/p2p/libtorrent/default.nix
index e34dcf356408..26c19c32b689 100644
--- a/pkgs/tools/networking/p2p/libtorrent/default.nix
+++ b/pkgs/tools/networking/p2p/libtorrent/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, pkgconfig
 , libtool, autoconf, automake, cppunit
-, openssl, libsigcxx, zlib, boost }:
+, openssl, libsigcxx, zlib, boost, boost-build }:
 
 stdenv.mkDerivation rec {
   name = "libtorrent-${version}";
@@ -13,9 +13,13 @@ stdenv.mkDerivation rec {
     sha256 = "0h6gfj0swhjzxmpqgdma4i9kr99gsfhb6j3icpfbg09hcza3zhiv";
   };
 
-  buildInputs = [ pkgconfig libtool autoconf automake cppunit openssl libsigcxx zlib boost ];
+  buildInputs = [ pkgconfig libtool autoconf automake cppunit openssl libsigcxx zlib boost boost-build ];
 
-  preConfigure = "./autotool.sh";
+  # preConfigure = "./autotool.sh";
+
+  buildPhase = "bjam release";
+
+  installPhase = "bjam --prefix=$out release install";
 
   meta = with stdenv.lib; {
     homepage = http://www.libtorrent.org/;
