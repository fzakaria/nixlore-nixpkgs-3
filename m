From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] dosbox: build on darwin
Date: Fri, 20 Apr 2018 11:51:02 +0000
Message-ID: <39230.patch.0a11867aec8b@nixpkgs.nixlore.dev>
In-Reply-To: <39230@nixpkgs.nixlore.dev>
References: <39230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39230/commits/0a11867aec8b5924b37d45807c76bdfff0ba794e
X-GitHub-Login: joehealy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes dosbox issue on dariwn

(cherry picked from commit 010475bb8b3722390cbdc1606773df70314a6ec2)
---
 pkgs/misc/emulators/dosbox/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox/default.nix b/pkgs/misc/emulators/dosbox/default.nix
index f7400e4b7615..454427c9066b 100644
--- a/pkgs/misc/emulators/dosbox/default.nix
+++ b/pkgs/misc/emulators/dosbox/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, SDL, makeDesktopItem, mesa }:
+{ stdenv, lib, fetchurl, SDL, makeDesktopItem, mesa }:
 
-stdenv.mkDerivation rec { 
+stdenv.mkDerivation rec {
   name = "dosbox-0.74";
 
   src = fetchurl {
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
         url = "http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/games-emulation/dosbox/files/dosbox-0.74-gcc46.patch?revision=1.1";
         sha256 = "03iv1ph7fccfw327ngnhvzwyiix7fsbdb5mmpxivzkidhlrssxq9";
       })
+      (fetchurl {
+        url = "https://svnweb.freebsd.org/ports/head/emulators/dosbox/files/patch-src_gui_sdlmain.cpp?revision=435580&view=co&pathrev=435580";
+        sha256 = "1mbj5wrn53k0zds2adys34949vzsbfgm0pmsyx14v9j0cxi7drca";
+        name = "patch-src_gui_sdlmain.cpp";
+      })
     ];
 
   patchFlags = "-p0";
@@ -22,6 +27,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ SDL mesa ];
 
+  configureFlags = lib.optional stdenv.isDarwin "--disable-sdltest";
+
   desktopItem = makeDesktopItem {
     name = "dosbox";
     exec = "dosbox";
