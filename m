From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] netsurf: Removes unneeded things
Date: Thu, 25 Jul 2019 01:26:15 +0000
Message-ID: <65360.patch.53d094bc8b2b@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360/commits/53d094bc8b2b8dc05a7834100cee4367ef720fe6
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes native build inputs
---
 pkgs/applications/misc/netsurf/browser/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/netsurf/browser/default.nix b/pkgs/applications/misc/netsurf/browser/default.nix
index db39e97018af..55cb329fbe9a 100644
--- a/pkgs/applications/misc/netsurf/browser/default.nix
+++ b/pkgs/applications/misc/netsurf/browser/default.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchurl, fetchpatch, pkgconfig, libpng, openssl, curl, gtk2, check, SDL
-, libxml2, libidn, perl, nettools, perlPackages, xxd
 , libXcursor, libXrandr, makeWrapper
 , libwebp
+, libxml2, libidn, perl, perlPackages, xxd
 , uilib ? "framebuffer"
-, buildsystem
 , nsgenbind
 , libnsfb
 , libwapcaplet
@@ -26,8 +25,6 @@ stdenv.mkDerivation rec {
   name = "netsurf-${version}";
   version = "3.9";
 
-  # UI libs incldue Framebuffer, and gtk
-
   src = fetchurl {
     url = "http://download.netsurf-browser.org/netsurf/releases/source/netsurf-${version}-src.tar.gz";
     sha256 = "1hzcm2s2wh5sapgr000lg63hcdbj6hyajxl43xa1x80kc5piqbyp";
@@ -43,16 +40,17 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    perl
+    perlPackages.HTMLParser
     pkgconfig
     xxd
   ] ++ stdenv.lib.optionals (uilib == "gtk") [
     wrapGAppsHook
   ];
 
-  buildInputs = [ libpng openssl curl gtk2 check libxml2 libidn perl
-    nettools perlPackages.HTMLParser libXcursor libXrandr makeWrapper SDL
+  buildInputs = [ libpng openssl curl gtk2 check libxml2 libidn
+    libXcursor libXrandr makeWrapper SDL
     libwebp
-    buildsystem
     nsgenbind
     libnsfb
     libwapcaplet
@@ -78,7 +76,6 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
     "TARGET=${uilib}"
   ];
 
