From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ! fixup
Date: Thu, 03 Oct 2019 09:11:00 +0000
Message-ID: <70312.patch.2e1b9a8159e5@nixpkgs.nixlore.dev>
In-Reply-To: <70312@nixpkgs.nixlore.dev>
References: <70312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70312/commits/2e1b9a8159e5cbbc55f761c3d3ac62952424147c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../urxvt-bidi/default.nix                    | 25 ++++++-------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/rxvt_unicode-plugins/urxvt-bidi/default.nix b/pkgs/applications/misc/rxvt_unicode-plugins/urxvt-bidi/default.nix
index 5d82604c369c..3e67e4ec085f 100644
--- a/pkgs/applications/misc/rxvt_unicode-plugins/urxvt-bidi/default.nix
+++ b/pkgs/applications/misc/rxvt_unicode-plugins/urxvt-bidi/default.nix
@@ -1,13 +1,6 @@
-{
-  buildPerlPackage,
-  stdenv,
-  fetchurl,
-  perl,
-  pkgconfig,
-  fribidi
-}:
+{ lib, fetchurl, perlPackages, pkgconfig, fribidi }:
 
-buildPerlPackage rec {
+perlPackages.buildPerlPackage rec {
   pname = "urxvt-bidi";
   version = "2.15";
 
@@ -16,18 +9,14 @@ buildPerlPackage rec {
     sha256 = "1w65xbi4mw5acsrpv3phyzv82ghb29kpbb3b1b1gcinlfxl6f61m";
   };
 
-  nativeBuildInputs = [
-    perl
-    pkgconfig
-    perl.pkgs.ExtUtilsPkgConfig
-    fribidi
-  ];
+  nativeBuildInputs = [ pkgconfig perlPackages.ExtUtilsPkgConfig ];
+  buildInputs = [ fribidi ];
+
   postInstall = ''
-    mkdir -p "$out/lib/urxvt/perl"
-    cp misc/bidi "$out/lib/urxvt/perl"
+    install -Dm555 misc/bidi "$out/lib/urxvt/perl/bidi"
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Text::Bidi Perl package using fribidi, providing a urxvt plugin";
     homepage = "https://github.com/mkamensky/Text-Bidi";
     maintainers = with maintainers; [ doronbehar ];
