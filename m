From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: Fix build
Date: Sun, 28 Jun 2015 10:34:46 +0000
Message-ID: <8540.patch.e0fe416a078c@nixpkgs.nixlore.dev>
In-Reply-To: <8540@nixpkgs.nixlore.dev>
References: <8540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8540/commits/e0fe416a078cd9d0657429970052601d7c06443f
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'rm libmbedtls.so.8' in postInstall is failing since the .so version is
now 9, which breaks the build due to #7524. Conveniently it looks like
the whole postInstall script can be dropped, as installPhase seems to be
already doing the right thing:

-r--r--r-- 1 root nixbld 792448 Jan  1  1970 libmbedtls.a
lrwxrwxrwx 1 root nixbld     15 Jan  1  1970 libmbedtls.so -> libmbedtls.so.9
-r-xr-xr-x 1 root nixbld 623571 Jan  1  1970 libmbedtls.so.9
lrwxrwxrwx 1 root nixbld     12 Jan  1  1970 libpolarssl.a -> libmbedtls.a
lrwxrwxrwx 1 root nixbld     13 Jan  1  1970 libpolarssl.so -> libmbedtls.so
---
 pkgs/development/libraries/mbedtls/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index ae8ff907f256..c37aea46eed5 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -22,13 +22,6 @@ stdenv.mkDerivation rec {
     "DESTDIR=\${out}"
   ];
 
-  postInstall = ''
-    rm $out/lib/lib{mbedtls.so.8,polarssl.{a,so}}
-    ln -s libmbedtls.so $out/lib/libmbedtls.so.8
-    ln -s libmbedtls.so $out/lib/libpolarssl.so
-    ln -s libmbedtls.a $out/lib/libpolarssl.a
-  '';
-
   doCheck = true;
 
   meta = with stdenv.lib; {
