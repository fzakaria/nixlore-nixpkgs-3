From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: make "nettools" optional
Date: Thu, 07 Jul 2016 18:32:59 +0000
Message-ID: <16783.patch.e48b3bf8b20c@nixpkgs.nixlore.dev>
In-Reply-To: <16783@nixpkgs.nixlore.dev>
References: <16783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16783/commits/e48b3bf8b20c6d11d7e84e1336afa415cc91c4eb
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"nettools" does not seem to be needed for gnutls to work on
Darwin. "nettools" is only available on Linux systems, so make it an
"optional" build input for gnutls.
---
 pkgs/development/libraries/gnutls/generic.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gnutls/generic.nix b/pkgs/development/libraries/gnutls/generic.nix
index 709da27e7978..8fe406eed77d 100644
--- a/pkgs/development/libraries/gnutls/generic.nix
+++ b/pkgs/development/libraries/gnutls/generic.nix
@@ -35,11 +35,12 @@ stdenv.mkDerivation {
   # for the actual fix.
   enableParallelBuilding = !guileBindings;
 
-  buildInputs = [ lzo lzip nettle libtasn1 libidn p11_kit zlib gmp autogen nettools ]
+  buildInputs = [ lzo lzip nettle libtasn1 libidn p11_kit zlib gmp autogen ]
     ++ lib.optional (stdenv.isFreeBSD || stdenv.isDarwin) libiconv
     ++ lib.optional (tpmSupport && stdenv.isLinux) trousers
     ++ [ unbound ]
-    ++ lib.optional guileBindings guile;
+    ++ lib.optional guileBindings guile
+    ++ lib.optional stdenv.isLinux nettools;
 
   nativeBuildInputs = [ perl pkgconfig ] ++ nativeBuildInputs;
 
