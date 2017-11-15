From: "Thomas Friese" <tasmo@tasmo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/74] adds docbook as dependency
Date: Wed, 15 Nov 2017 22:48:12 +0000
Message-ID: <31719.patch.4cdcc99af014@nixpkgs.nixlore.dev>
In-Reply-To: <31719@nixpkgs.nixlore.dev>
References: <31719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31719/commits/4cdcc99af014034c9f1725048b374893b22934ca
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/newsboat/default.nix             | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
index 5773dd91d477..531aefd03771 100644
--- a/pkgs/applications/networking/feedreaders/newsboat/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsboat/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, sqlite, curl, pkgconfig, libxml2, stfl, json-c-0-11, ncurses
-, gettext, asciidoc, libiconv, makeWrapper, perl, fetchpatch }:
+, gettext, asciidoc, docbook_xml_xslt, libiconv, makeWrapper, perl, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
@@ -11,8 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "82d5e3e2a6dab845aac0bf72580f46c2756375d49214905a627284e5bc32e327";
   };
 
+  outputs = [ "out" "doc" ];
+
   buildInputs
-    = [ pkgconfig sqlite curl libxml2 stfl json-c-0-11 ncurses gettext asciidoc perl libiconv ]
+    = [ pkgconfig sqlite curl libxml2 stfl json-c-0-11 ncurses gettext asciidoc docbook_xml_xslt libiconv ]
       ++ stdenv.lib.optional stdenv.isDarwin makeWrapper;
 
   preBuild = ''
