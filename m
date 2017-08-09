From: "Grant Wu" <grantwwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Initial attempt to update libtorrent
Date: Wed, 09 Aug 2017 05:34:32 +0000
Message-ID: <28058.patch.9fe34bd13ec3@nixpkgs.nixlore.dev>
In-Reply-To: <28058@nixpkgs.nixlore.dev>
References: <28058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28058/commits/9fe34bd13ec31f6fd040f9d789bef6a43250d425
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/p2p/libtorrent/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/p2p/libtorrent/default.nix b/pkgs/tools/networking/p2p/libtorrent/default.nix
index 3ff028342472..e34dcf356408 100644
--- a/pkgs/tools/networking/p2p/libtorrent/default.nix
+++ b/pkgs/tools/networking/p2p/libtorrent/default.nix
@@ -1,21 +1,21 @@
 { stdenv, fetchFromGitHub, pkgconfig
 , libtool, autoconf, automake, cppunit
-, openssl, libsigcxx, zlib }:
+, openssl, libsigcxx, zlib, boost }:
 
 stdenv.mkDerivation rec {
   name = "libtorrent-${version}";
-  version = "0.13.6";
+  version = "1.1.14";
 
   src = fetchFromGitHub rec {
-    owner = "rakshasa";
+    owner = "arvidn";
     repo = "libtorrent";
-    rev = "${version}";
-    sha256 = "1rvrxgb131snv9r6ksgzmd74rd9z7q46bhky0zazz7dwqqywffcp";
+    rev = "libtorrent-1_1_4";
+    sha256 = "0h6gfj0swhjzxmpqgdma4i9kr99gsfhb6j3icpfbg09hcza3zhiv";
   };
 
-  buildInputs = [ pkgconfig libtool autoconf automake cppunit openssl libsigcxx zlib ];
+  buildInputs = [ pkgconfig libtool autoconf automake cppunit openssl libsigcxx zlib boost ];
 
-  preConfigure = "./autogen.sh";
+  preConfigure = "./autotool.sh";
 
   meta = with stdenv.lib; {
     homepage = http://www.libtorrent.org/;
