From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] add libiconv to xml
Date: Sat, 08 Dec 2018 09:27:40 +0000
Message-ID: <51721.patch.d3f1e0884263@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/d3f1e0884263442116b02a016d87d1493ac0349a
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build error (on darwin?)

In file included from xml_puller.c:18:
./xml_puller.h:17:10: fatal error: 'iconv.h' file not found
         ^~~~~~~~~
1 error generated.
---
 pkgs/tools/text/gawk/gawkextlib.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index ff54e3801a8f..bffb1e5594cb 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -1,7 +1,7 @@
 { stdenv, recurseIntoAttrs, fetchgit, writeText, pkgconfig, autoreconfHook,
-autoconf, automake, libtool, texinfo, gettext, gawk, rapidjson, gd, shapelib,
-libharu, lmdb, gmp, glibcLocales, mpfr, more, postgresql, hiredis, expat, tre,
-makeWrapper
+autoconf, automake, libiconv, libtool, texinfo, gettext, gawk, rapidjson, gd,
+shapelib, libharu, lmdb, gmp, glibcLocales, mpfr, more, postgresql, hiredis,
+expat, tre, makeWrapper
 }:
 
 let
@@ -83,7 +83,7 @@ in recurseIntoAttrs {
   nl_langinfo = buildGawkextlibExtension "nl_langinfo" [              ];
   pgsql       = buildGawkextlibExtension "pgsql"       [ postgresql   ];
   redis       = buildGawkextlibExtension "redis"       [ hiredis      ];
-  xml         = buildGawkextlibExtension "xml"         [ expat        ];
+  xml         = buildGawkextlibExtension "xml"         [ expat libiconv ];
   timex       = buildGawkextlibExtension "timex"       [              ];
   select      = buildGawkextlibExtension "select"      [ more         ];
 }
