From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 01:25:44 +0000
Message-ID: <57027.c475461733@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475461733
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The uim failure is extremely weird. The GIO sniffing change would be my main suspect but nothing really changed:

https://gitlab.gnome.org/GNOME/gdk-pixbuf/blob/2.38.1/meson.build#L194-198

This patch fixes this:
```patch
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub
+{ stdenv, fetchFromGitHub, shared-mime-info
 , autoconf, automake, intltool, libtool, pkgconfig, cmake
 , ruby, librsvg
 , ncurses, m17n_lib, m17n_db, expat
@@ -129,6 +129,10 @@ stdenv.mkDerivation rec {
 
   dontUseCmakeConfigure = true;
 
+  preBuild = ''
+    export XDG_DATA_DIRS="${shared-mime-info}/share"
+  '';
+
   meta = with stdenv.lib; {
     homepage    = src.meta.homepage;
     description = "A multilingual input method framework";
```
But when I try to reproduce it, it works fine even without any mime help:
```nix
let
  nixpkgs = import <nixpkgs> {};
in
with nixpkgs.pkgs;

let
  source = fetchurl {
    url = https://github.com/uim/uim/raw/e82be288c87b8d0e8ea5ed671c76dad4b053f14f/pixmaps/uim-dict.svg;
    sha256 = "0pfp9ab4bbcw4547jm0rxyhqy59qy73rfn3bckyxhghd663q975x";
  };
in runCommand "rsvg-convert-test" {
    nativeBuildInputs = [ librsvg ];
  } ''
    mkdir -p $out

    rsvg-convert -w 48 -h 48 -f png ${source} -o $out/uim-dict.png
  ''
```
