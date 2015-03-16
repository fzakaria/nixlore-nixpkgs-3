From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg21: Add texinfo as a dependency
Date: Mon, 16 Mar 2015 00:34:01 +0000
Message-ID: <6826.patch.6a8a739d689c@nixpkgs.nixlore.dev>
In-Reply-To: <6826@nixpkgs.nixlore.dev>
References: <6826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6826/commits/6a8a739d689c1e8fd6699edda2cc7bd7d2cf3062
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds texinfo as a dependency, without which the build will fail.
---
 pkgs/tools/security/gnupg/21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
index cebb61e62d5a..db71408d12d4 100644
--- a/pkgs/tools/security/gnupg/21.nix
+++ b/pkgs/tools/security/gnupg/21.nix
@@ -1,6 +1,6 @@
 { fetchurl, stdenv, pkgconfig, libgcrypt, libassuan, libksba, npth
 , readline ? null, libusb ? null, gnutls ? null, adns ? null, openldap ? null
-, zlib ? null, bzip2 ? null, pinentry ? null, autoreconfHook, gettext
+, zlib ? null, bzip2 ? null, pinentry ? null, autoreconfHook, gettext, texinfo
 , pcsclite
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     pkgconfig libgcrypt libassuan libksba npth
     readline libusb gnutls adns openldap zlib bzip2
-    autoreconfHook gettext
+    autoreconfHook gettext texinfo
   ];
 
   configureFlags =
