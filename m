From: "Mike Sperber" <sperber@deinprogramm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make libusb a dependency of GnuPG only on Linux.
Date: Wed, 15 Jul 2015 06:55:55 +0000
Message-ID: <8827.patch.e926b106f5e3@nixpkgs.nixlore.dev>
In-Reply-To: <8827@nixpkgs.nixlore.dev>
References: <8827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8827/commits/e926b106f5e37bb4d0421bb83b8d981f578a7dd5
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks the Mac OS X build.
---
 pkgs/tools/security/gnupg/21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
index 8ef96d4d14ea..3527cebd28c2 100644
--- a/pkgs/tools/security/gnupg/21.nix
+++ b/pkgs/tools/security/gnupg/21.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     pkgconfig libgcrypt libassuan libksba npth
     autoreconfHook gettext texinfo
-    readline libusb gnutls adns openldap zlib bzip2
-  ];
+    readline gnutls adns openldap zlib bzip2
+  ] ++ stdenv.lib.optional stdenv.isLinux libusb;
 
   configureFlags = optional x11Support "--with-pinentry-pgm=${pinentry}/bin/pinentry";
 
