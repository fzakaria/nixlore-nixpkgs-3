From: "Thibaut Robert" <thibaut.robert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openconnect: add support for pkcs11 smartcards
Date: Sat, 14 Sep 2019 10:55:41 +0000
Message-ID: <68780.patch.eae47b468fc2@nixpkgs.nixlore.dev>
In-Reply-To: <68780@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780/commits/eae47b468fc259ef99db692e7e912b7cf71643a0
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index a926ef1e1ddc..3a9a17cf91c2 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchurl, pkgconfig, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib, fetchgit, darwin } :
+{ stdenv, fetchurl, pkgconfig, openssl ? null, gnutls ? null, gmp, libxml2, p11-kit, libp11 ? null, stoken, zlib, fetchgit, darwin } :
 
 assert (openssl != null) == (gnutls == null);
+assert (openssl != null) -> (libp11 != null);
 
 let vpnc = fetchgit {
   url = "git://git.infradead.org/users/dwmw2/vpnc-scripts.git";
@@ -27,8 +28,9 @@ in stdenv.mkDerivation rec {
     "--without-openssl-version-check"
   ];
 
-  buildInputs = [ openssl gnutls gmp libxml2 stoken zlib ]
-    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;
+  buildInputs = [ openssl gnutls gmp libxml2 p11-kit stoken zlib ]
+    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC
+    ++ stdenv.lib.optional (openssl != null) libp11;
   nativeBuildInputs = [ pkgconfig ];
 
   meta = with stdenv.lib; {
