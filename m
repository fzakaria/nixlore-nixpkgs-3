From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/73] gjs: add 1.40.1 version
Date: Mon, 19 May 2014 20:24:37 +0000
Message-ID: <2694.patch.a343b9e38028@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694/commits/a343b9e380284b3e7adc3ecb6cf15199da3c1255
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.12/core/gjs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.12/core/gjs/default.nix b/pkgs/desktops/gnome-3/3.12/core/gjs/default.nix
index 429d147e728b..c1e5486d3a71 100644
--- a/pkgs/desktops/gnome-3/3.12/core/gjs/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/core/gjs/default.nix
@@ -1,18 +1,18 @@
-{ fetchurl, stdenv, pkgconfig, gnome3, gobjectIntrospection, spidermonkey_17, pango }:
+{ fetchurl, stdenv, pkgconfig, gnome3, gobjectIntrospection, spidermonkey_24, pango }:
 
 
 stdenv.mkDerivation rec {
-  name = "gjs-1.38.1";
+  name = "gjs-1.40.1";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gjs/1.38/${name}.tar.xz";
-    sha256 = "0xl1zc5ncaxqs5ww5j82rzqrg429l8pdapqclxiba7dxwyh6a83b";
+    url = "mirror://gnome/sources/gjs/1.40/${name}.tar.xz";
+    sha256 = "2f0d80ec96c6284785143abe51377d8a284977ea6c3cf0cef1020d92eae41793";
   };
 
   buildInputs = with gnome3;
     [ gobjectIntrospection pkgconfig glib pango ];
 
-  propagatedBuildInputs = [ spidermonkey_17 ];
+  propagatedBuildInputs = [ spidermonkey_24 ];
 
   meta = with stdenv.lib; {
     platforms = platforms.linux;
