From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/83] xara: use wxGTK_3
Date: Thu, 12 Apr 2018 15:55:49 +0000
Message-ID: <38858.patch.eaab8bb5780c@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/eaab8bb5780cd7105bed52459ec8c8f80023cd6a
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/xara/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/xara/default.nix b/pkgs/applications/graphics/xara/default.nix
index 4542de2d42fa..637ac123d47e 100644
--- a/pkgs/applications/graphics/xara/default.nix
+++ b/pkgs/applications/graphics/xara/default.nix
@@ -1,8 +1,9 @@
-{stdenv, fetchurl, automake, gettext, freetype, libxml2, pango, pkgconfig
-, wxGTK, gtk2, perl, zip}:
+{ stdenv, fetchurl, automake, gettext, freetype, libxml2, pango, pkgconfig
+, wxGTK_3, perl, zip }:
 
-stdenv.mkDerivation {
-  name = "xaralx-0.7r1785";
+stdenv.mkDerivation rec {
+  name = "xaralx-${version}";
+  version = "0.7r1785";
 
   src = fetchurl {
     url = http://downloads2.xara.com/opensource/XaraLX-0.7r1785.tar.bz2;
@@ -10,7 +11,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ automake pkgconfig gettext perl zip ];
-  buildInputs = [ wxGTK gtk2 libxml2 freetype pango ];
+  buildInputs = [ wxGTK_3 libxml2 freetype pango ];
 
   configureFlags = "--disable-svnversion";
 
