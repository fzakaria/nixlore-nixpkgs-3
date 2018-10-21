From: "royneary" <christian@ulrich.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libgnurl: fix idn support; use mirror url; add http2 support
Date: Sun, 21 Oct 2018 19:28:08 +0000
Message-ID: <48792.patch.bf9412fe9700@nixpkgs.nixlore.dev>
In-Reply-To: <48792@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792/commits/bf9412fe970049ce45c695a82781dd6672999a0a
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgnurl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libgnurl/default.nix b/pkgs/development/libraries/libgnurl/default.nix
index 2ec746ee1743..6938cfd8c51d 100644
--- a/pkgs/development/libraries/libgnurl/default.nix
+++ b/pkgs/development/libraries/libgnurl/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, libtool, groff, perl, pkgconfig, python2, zlib, gnutls, libidn }:
+{ stdenv, fetchurl, libtool, groff, perl, pkgconfig, python2, zlib, gnutls,
+  libidn2, libunistring, nghttp2 }:
 
 stdenv.mkDerivation rec {
   version = "7.61.1";
@@ -6,13 +7,13 @@ stdenv.mkDerivation rec {
   name = "libgnurl-${version}";
 
   src = fetchurl {
-    url = "https://ftp.gnu.org/gnu/gnunet/gnurl-${version}.tar.gz";
+    url = "mirror://gnu/gnunet/gnurl-${version}.tar.gz";
     sha256 = "0y56k15vp3m2r8q6mnc6ivflwq9lv6npdhbbvxxcf4r8vwjhv91q";
   };
 
   nativeBuildInputs = [ libtool groff perl pkgconfig python2 ];
     
-  buildInputs = [ gnutls zlib libidn ];
+  buildInputs = [ gnutls zlib libidn2 libunistring nghttp2 ];
 
   configureFlags = [
     "--disable-ntlm-wb"
