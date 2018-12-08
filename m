From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] add recurseIntoAttrs
Date: Sat, 08 Dec 2018 09:27:38 +0000
Message-ID: <51721.patch.cd4c8381b718@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/cd4c8381b7181fd021964a6b4e1f00ceea52c07f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 15732e59ef91..b0e562b2aafd 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchgit, writeText, pkgconfig, autoreconfHook, autoconf, automake
-, libtool, texinfo, gettext, gawk, rapidjson, gd, shapelib, libharu, lmdb, gmp
-, glibcLocales, mpfr, more, postgresql, hiredis, expat, tre, makeWrapper
+{ stdenv, recurseIntoAttrs, fetchgit, writeText, pkgconfig, autoreconfHook,
+autoconf, automake, libtool, texinfo, gettext, gawk, rapidjson, gd, shapelib,
+libharu, lmdb, gmp, glibcLocales, mpfr, more, postgresql, hiredis, expat, tre,
+makeWrapper
 }:
 
 let
@@ -64,7 +65,7 @@ let
       cp ../lib/gawkextlib.h $out/lib/.
     '';
   });
-in {
+in recurseIntoAttrs {
 
 # callPackage injects extra items into the root attrSet
   inherit gawkextlib;
