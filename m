From: "dev.hell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] profanity: Add libXScrnSaver and libX11 buildInputs
Date: Sun, 04 Jan 2015 21:41:52 +0000
Message-ID: <5582.patch.799f94185fcc@nixpkgs.nixlore.dev>
In-Reply-To: <5582@nixpkgs.nixlore.dev>
References: <5582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5582/commits/799f94185fcc40353bf8deb156543dd59b092ad3
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds libXScrnSaver and libX11 to the buildInputs.

Thanks to @aszlig for spotting this.
---
 .../networking/instant-messengers/profanity/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index 8f28c572b000..c7c8612b8b6e 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, automake, autoconf, pkgconfig, glib, openssl, expat, ncurses, libnotify, libotr, curl, libstrophe }:
+{ stdenv, fetchurl, automake, autoconf, pkgconfig, glib, openssl, expat, ncurses, libnotify, libotr, curl, libstrophe, libXScrnSaver, libX11 }:
 
 stdenv.mkDerivation rec {
   name = "profanity-${version}";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0qzwqxcxf695z3gf94psd2x619vlp4hkkjmkrpsla1ns0f6v6dkl";
   };
 
-  buildInputs = [ automake autoconf pkgconfig glib openssl expat ncurses libnotify libotr curl libstrophe ];
+  buildInputs = [ automake autoconf pkgconfig glib openssl expat ncurses libnotify libotr curl libstrophe libXScrnSaver libX11 ];
 
   preConfigure = "sh bootstrap.sh";
 
