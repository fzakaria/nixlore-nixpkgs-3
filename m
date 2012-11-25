From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "Attempt to fix Spotify"
Date: Sun, 25 Nov 2012 12:58:22 +0000
Message-ID: <196.patch.8b5406b0fa7b@nixpkgs.nixlore.dev>
In-Reply-To: <196@nixpkgs.nixlore.dev>
References: <196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196/commits/8b5406b0fa7b7829c449e4d66fbff32a9ca82429
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a1dfb7b9ae8f3e41318df21616906ed3028341b9.
---
 pkgs/applications/audio/spotify/default.nix | 27 ++++++---------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 1e9eac91adfa..a5c7918e4b68 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -1,38 +1,28 @@
-{
-  fetchurl, stdenv, dpkg, xlibs, qt4, alsaLib, makeWrapper, openssl, glib,
-  freetype, gdk_pixbuf, gtk, cairo, pango, atk, nss
-}:
+{ fetchurl, stdenv, dpkg, xlibs, qt4, alsaLib, makeWrapper, openssl }:
 
 assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 
-let version = "0.8.4.103";
-    
-    revision = "g9cb177b.260-1";
+let version = "0.8.3.278"; in
 
-in stdenv.mkDerivation {
+stdenv.mkDerivation {
   name = "spotify-${version}";
 
   src =
     if stdenv.system == "i686-linux" then 
       fetchurl {
-        url = "http://repository.spotify.com/pool/non-free/s/spotify/spotify-client_${version}.${revision}_i386.deb";
-        sha256 = "1iri6pgavgb06nx0l3myqryx7zd7cf22my8vh2v6w4kbvaajjl31";
+        url = "http://repository.spotify.com/pool/non-free/s/spotify/spotify-client_${version}.g21c7566.632-1_i386.deb";
+        sha256 = "7f587585365498c5182bd7f3beafaf511d883102f5cece66cf84f4f94077765b";
       }
     else if stdenv.system == "x86_64-linux" then 
       fetchurl {
-        url = "http://repository.spotify.com/pool/non-free/s/spotify/spotify-client_${version}.${revision}_amd64.deb";
-        sha256 = "0y5kyfa1gk16d9z67hgssam8hgzw6g5f7xsxk0lz3ak487xdwl6k";
+        url = "http://repository.spotify.com/pool/non-free/s/spotify/spotify-client_${version}.g21c7566.632-1_amd64.deb";
+        sha256 = "a37a13b1c1a8088a811054c732d85b9d6ccf0bd92ad4da75bfee6d70dc344b5e";
       }
     else throw "Spotify not supported on this platform.";
 
   buildInputs = [ dpkg makeWrapper ];
 
   unpackPhase = "true";
-
-  libraryPath = stdenv.lib.makeLibraryPath [
-    alsaLib freetype glib gdk_pixbuf gtk openssl qt4 stdenv.gcc.gcc
-    xlibs.libX11 xlibs.libXScrnSaver cairo pango atk nss
-  ];
   
   installPhase =
     ''
@@ -46,11 +36,10 @@ in stdenv.mkDerivation {
       mkdir $out/lib
       ln -s ${openssl}/lib/libssl.so $out/lib/libssl.so.0.9.8
       ln -s ${openssl}/lib/libcrypto.so $out/lib/libcrypto.so.0.9.8
-      ln -s ${nss}/lib/libnss3.so $out/lib/libnss3.so.1d
 
       patchelf \
         --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" \
-        --set-rpath $out/lib:$libraryPath:${stdenv.gcc.gcc}/lib64:$out/share/spotify \
+        --set-rpath ${stdenv.lib.makeLibraryPath [ xlibs.libXScrnSaver xlibs.libX11 qt4 alsaLib openssl stdenv.gcc.gcc ]}:${stdenv.gcc.gcc}/lib64:$out/lib \
         $out/bin/spotify
 
       preload=$out/libexec/spotify/libpreload.so
