From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librsvg: refactor to generic
Date: Tue, 05 Jul 2016 20:33:42 +0000
Message-ID: <16735.patch.1c2b26302c53@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735/commits/1c2b26302c5369f53efbb9473fb1b95bd41f2752
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor to generic in preparation for addition of 2.40.16
---
 pkgs/development/libraries/librsvg/2.40.9.nix |  6 ++
 .../development/libraries/librsvg/default.nix | 55 ----------------
 .../development/libraries/librsvg/generic.nix | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 73 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/development/libraries/librsvg/2.40.9.nix
 delete mode 100644 pkgs/development/libraries/librsvg/default.nix
 create mode 100644 pkgs/development/libraries/librsvg/generic.nix

diff --git a/pkgs/development/libraries/librsvg/2.40.9.nix b/pkgs/development/libraries/librsvg/2.40.9.nix
new file mode 100644
index 000000000000..1e07cf119208
--- /dev/null
+++ b/pkgs/development/libraries/librsvg/2.40.9.nix
@@ -0,0 +1,6 @@
+{ stdenv, callPackage }:
+callPackage ./generic.nix (rec {
+  version = "2.40.9";
+  sha256 = "0fplymmqqr28y24vcnb01szn62pfbqhk8p1ngns54x9m6mflr5hk";
+})
+
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
deleted file mode 100644
index 6147e847b33d..000000000000
--- a/pkgs/development/libraries/librsvg/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, stdenv, fetchurl, pkgconfig, glib, gdk_pixbuf, pango, cairo, libxml2, libgsf
-, bzip2, libcroco, libintlOrEmpty
-, withGTK ? false, gtk3 ? null
-, gobjectIntrospection ? null, enableIntrospection ? false }:
-
-# no introspection by default, it's too big
-
-stdenv.mkDerivation rec {
-  name = "librsvg-2.40.9";
-
-  src = fetchurl {
-    url    = "mirror://gnome/sources/librsvg/2.40/${name}.tar.xz";
-    sha256 = "0fplymmqqr28y24vcnb01szn62pfbqhk8p1ngns54x9m6mflr5hk";
-  };
-
-  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
-
-  outputs = [ "dev" "out" ];
-
-  buildInputs = [ libxml2 libgsf bzip2 libcroco pango libintlOrEmpty ]
-    ++ stdenv.lib.optional enableIntrospection [ gobjectIntrospection ];
-
-  propagatedBuildInputs = [ glib gdk_pixbuf cairo ] ++ lib.optional withGTK gtk3;
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  configureFlags = [ "--enable-introspection=auto" ]
-    ++ stdenv.lib.optional stdenv.isDarwin "--disable-Bsymbolic";
-
-  NIX_CFLAGS_COMPILE
-    = stdenv.lib.optionalString stdenv.isDarwin "-I${cairo.dev}/include/cairo";
-
-  # It wants to add loaders and update the loaders.cache in gdk-pixbuf
-  # Patching the Makefiles to it creates rsvg specific loaders and the
-  # relevant loader.cache here.
-  # The loaders.cache can be used by setting GDK_PIXBUF_MODULE_FILE to
-  # point to this file in a wrapper.
-  postConfigure = ''
-    GDK_PIXBUF=$out/lib/gdk-pixbuf-2.0/2.10.0
-    mkdir -p $GDK_PIXBUF/loaders
-    sed -e "s#gdk_pixbuf_moduledir = .*#gdk_pixbuf_moduledir = $GDK_PIXBUF/loaders#" \
-        -i gdk-pixbuf-loader/Makefile
-    sed -e "s#gdk_pixbuf_cache_file = .*#gdk_pixbuf_cache_file = $GDK_PIXBUF/loaders.cache#" \
-        -i gdk-pixbuf-loader/Makefile
-    sed -e "s#\$(GDK_PIXBUF_QUERYLOADERS)#GDK_PIXBUF_MODULEDIR=$GDK_PIXBUF/loaders \$(GDK_PIXBUF_QUERYLOADERS)#" \
-         -i gdk-pixbuf-loader/Makefile
-  '';
-
-  # Merge gdkpixbuf and librsvg loaders
-  postInstall = ''
-    mv $GDK_PIXBUF/loaders.cache $GDK_PIXBUF/loaders.cache.tmp
-    cat ${gdk_pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache.tmp > $GDK_PIXBUF/loaders.cache
-    rm $GDK_PIXBUF/loaders.cache.tmp
-  '';
-}
diff --git a/pkgs/development/libraries/librsvg/generic.nix b/pkgs/development/libraries/librsvg/generic.nix
new file mode 100644
index 000000000000..09fb9d62fe82
--- /dev/null
+++ b/pkgs/development/libraries/librsvg/generic.nix
@@ -0,0 +1,64 @@
+{ lib, stdenv, fetchurl, pkgconfig, glib, gdk_pixbuf, pango, cairo, libxml2, libgsf
+, bzip2, libcroco, libintlOrEmpty
+, withGTK ? false, gtk3 ? null
+, gobjectIntrospection ? null, enableIntrospection ? false, version, sha256 }:
+
+# no introspection by default, it's too big
+
+stdenv.mkDerivation rec {
+  name = "librsvg-${version}";
+
+  src = fetchurl {
+    inherit sha256;
+    url = "mirror://gnome/sources/librsvg/2.40/${name}.tar.xz";
+  };
+
+  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
+
+  outputs = [ "dev" "out" ];
+
+  buildInputs = [ libxml2 libgsf bzip2 libcroco pango libintlOrEmpty ]
+    ++ stdenv.lib.optional enableIntrospection [ gobjectIntrospection ];
+
+  propagatedBuildInputs = [ glib gdk_pixbuf cairo ]
+    ++ lib.optional withGTK gtk3;
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  configureFlags = [ "--enable-introspection=auto" ]
+    ++ stdenv.lib.optional stdenv.isDarwin "--disable-Bsymbolic";
+
+  NIX_CFLAGS_COMPILE
+    = stdenv.lib.optionalString stdenv.isDarwin "-I${cairo.dev}/include/cairo";
+
+  # It wants to add loaders and update the loaders.cache in gdk-pixbuf
+  # Patching the Makefiles to it creates rsvg specific loaders and the
+  # relevant loader.cache here.
+  # The loaders.cache can be used by setting GDK_PIXBUF_MODULE_FILE to
+  # point to this file in a wrapper.
+  postConfigure = ''
+    GDK_PIXBUF=$out/lib/gdk-pixbuf-2.0/2.10.0
+    mkdir -p $GDK_PIXBUF/loaders
+    sed -e "s#gdk_pixbuf_moduledir = .*#gdk_pixbuf_moduledir = $GDK_PIXBUF/loaders#" \
+        -i gdk-pixbuf-loader/Makefile
+    sed -e "s#gdk_pixbuf_cache_file = .*#gdk_pixbuf_cache_file = $GDK_PIXBUF/loaders.cache#" \
+        -i gdk-pixbuf-loader/Makefile
+    sed -e "s#\$(GDK_PIXBUF_QUERYLOADERS)#GDK_PIXBUF_MODULEDIR=$GDK_PIXBUF/loaders \$(GDK_PIXBUF_QUERYLOADERS)#" \
+         -i gdk-pixbuf-loader/Makefile
+  '';
+
+  # Merge gdkpixbuf and librsvg loaders
+  postInstall = ''
+    mv $GDK_PIXBUF/loaders.cache $GDK_PIXBUF/loaders.cache.tmp
+    cat ${gdk_pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache.tmp > $GDK_PIXBUF/loaders.cache
+    rm $GDK_PIXBUF/loaders.cache.tmp
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Projects/LibRsvg;
+    license = licenses.lgpl2Plus;
+    description = "A library to render SVG files using cairo";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ vrthra ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5b2c7013c71..a4baa8fb10ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8297,7 +8297,9 @@ in
 
   libqalculate = callPackage ../development/libraries/libqalculate { };
 
-  librsvg = callPackage ../development/libraries/librsvg { };
+  librsvg_2_40_9 = callPackage ../development/libraries/librsvg/2.40.9.nix { };
+
+  librsvg = librsvg_2_40_9;
 
   librsync = callPackage ../development/libraries/librsync { };
 
