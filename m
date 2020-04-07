From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dia: format with nixpkgs-fmt
Date: Tue, 07 Apr 2020 06:26:24 +0000
Message-ID: <84555.patch.c06918fb2fe6@nixpkgs.nixlore.dev>
In-Reply-To: <84555@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555/commits/c06918fb2fe696f6c8d3b4858b5e009eecdda8aa
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and reorder the attributes
---
 pkgs/applications/graphics/dia/default.nix | 62 +++++++++++++++++-----
 1 file changed, 50 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/graphics/dia/default.nix b/pkgs/applications/graphics/dia/default.nix
index 3984cfc17ca5..bd2ac68d8c6a 100644
--- a/pkgs/applications/graphics/dia/default.nix
+++ b/pkgs/applications/graphics/dia/default.nix
@@ -1,7 +1,24 @@
-{ stdenv, fetchgit, autoconf, automake, libtool, gtk2, pkgconfig, perlPackages,
-libxml2, gettext, python, libxml2Python, docbook5, docbook_xsl,
-libxslt, intltool, libart_lgpl, withGNOME ? false, libgnomeui,
-gtk-mac-integration-gtk2 }:
+{ stdenv
+, fetchgit
+, autoconf
+, automake
+, libtool
+, gtk2
+, pkgconfig
+, perlPackages
+, libxml2
+, gettext
+, python
+, libxml2Python
+, docbook5
+, docbook_xsl
+, libxslt
+, intltool
+, libart_lgpl
+, withGNOME ? false
+, libgnomeui
+, gtk-mac-integration-gtk2
+}:
 
 stdenv.mkDerivation {
   pname = "dia";
@@ -13,19 +30,40 @@ stdenv.mkDerivation {
     sha256 = "1fyxfrzdcs6blxhkw3bcgkksaf3byrsj4cbyrqgb4869k3ynap96";
   };
 
-  buildInputs =
-    [ gtk2 libxml2 gettext python libxml2Python docbook5
-      libxslt docbook_xsl libart_lgpl ]
-      ++ stdenv.lib.optional withGNOME libgnomeui
-      ++ stdenv.lib.optional stdenv.isDarwin gtk-mac-integration-gtk2;
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkgconfig
+    intltool
+  ] ++ (with perlPackages; [
+    perl
+    XMLParser
+  ]);
 
-  nativeBuildInputs = [ autoconf automake libtool pkgconfig intltool ]
-    ++ (with perlPackages; [ perl XMLParser ]);
+  buildInputs = [
+    gtk2
+    libxml2
+    gettext
+    python
+    libxml2Python
+    docbook5
+    libxslt
+    docbook_xsl
+    libart_lgpl
+  ] ++ stdenv.lib.optionals withGNOME [
+    libgnomeui
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
+    gtk-mac-integration-gtk2
+  ];
+
+  configureFlags = stdenv.lib.optionals withGNOME [
+    "--enable-gnome"
+  ];
 
   preConfigure = ''
     NOCONFIGURE=1 ./autogen.sh # autoreconfHook is not enough
   '';
-  configureFlags = stdenv.lib.optional withGNOME "--enable-gnome";
 
   hardeningDisable = [ "format" ];
 
