From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] librsvg: Fix libintl undefined symbols on Darwin
Date: Wed, 01 Apr 2015 16:46:31 +0000
Message-ID: <7126.patch.d68a0554b67c@nixpkgs.nixlore.dev>
In-Reply-To: <7126@nixpkgs.nixlore.dev>
References: <7126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7126/commits/d68a0554b67cfb6c40d5da950747066f1e97a627
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsvg/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 3ed89ec8a8a5..9589298ecd50 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, glib, gdk_pixbuf, pango, cairo, libxml2, libgsf
-, bzip2, libcroco
+, bzip2, libcroco, libintlOrEmpty
 , gtk3 ? null
 , gobjectIntrospection ? null, enableIntrospection ? false }:
 
@@ -13,7 +13,9 @@ stdenv.mkDerivation rec {
     sha256 = "0fplymmqqr28y24vcnb01szn62pfbqhk8p1ngns54x9m6mflr5hk";
   };
 
-  buildInputs = [ libxml2 libgsf bzip2 libcroco pango ]
+  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
+
+  buildInputs = [ libxml2 libgsf bzip2 libcroco pango libintlOrEmpty ]
     ++ stdenv.lib.optional enableIntrospection [ gobjectIntrospection ];
 
   propagatedBuildInputs = [ glib gdk_pixbuf cairo gtk3 ];
