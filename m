From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glimpse: init at 0.1.2
Date: Mon, 02 Mar 2020 22:35:09 +0000
Message-ID: <81563.patch.bf40cdce5342@nixpkgs.nixlore.dev>
In-Reply-To: <81563@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563/commits/bf40cdce53429af33ecc1d5168eac4096dd75473
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/glimpse/default.nix | 177 ++++++++++++
 .../graphics/glimpse/plugins/default.nix      | 260 ++++++++++++++++++
 .../plugins/patches/focusblur-glib.patch      | 200 ++++++++++++++
 .../glimpse/remove-cc-reference.patch         |  13 +
 .../applications/graphics/glimpse/wrapper.nix |  30 ++
 pkgs/top-level/all-packages.nix               |  12 +
 6 files changed, 692 insertions(+)
 create mode 100644 pkgs/applications/graphics/glimpse/default.nix
 create mode 100644 pkgs/applications/graphics/glimpse/plugins/default.nix
 create mode 100644 pkgs/applications/graphics/glimpse/plugins/patches/focusblur-glib.patch
 create mode 100644 pkgs/applications/graphics/glimpse/remove-cc-reference.patch
 create mode 100644 pkgs/applications/graphics/glimpse/wrapper.nix

diff --git a/pkgs/applications/graphics/glimpse/default.nix b/pkgs/applications/graphics/glimpse/default.nix
new file mode 100644
index 000000000000..8b3573d78830
--- /dev/null
+++ b/pkgs/applications/graphics/glimpse/default.nix
@@ -0,0 +1,177 @@
+{ stdenv
+, lib
+, fetchurl
+, substituteAll
+, pkgconfig
+, intltool
+, babl
+, gegl
+, gtk2
+, glib
+, gdk-pixbuf
+, isocodes
+, pango
+, cairo
+, freetype
+, fontconfig
+, lcms
+, libpng
+, libjpeg
+, poppler
+, poppler_data
+, libtiff
+, libmng
+, librsvg
+, libwmf
+, zlib
+, libzip
+, ghostscript
+, aalib
+, shared-mime-info
+, python2Packages
+, libexif
+, gettext
+, xorg
+, glib-networking
+, libmypaint
+, gexiv2
+, harfbuzz
+, mypaint-brushes1
+, libwebp
+, libheif
+, libgudev
+, openexr
+, AppKit
+, Cocoa
+, gtk-mac-integration-gtk2
+}:
+
+let
+  inherit (python2Packages) pygtk wrapPython python;
+in stdenv.mkDerivation rec {
+  pname = "glimpse";
+  version = "0.1.2";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchurl {
+    url = "https://github.com/glimpse-editor/Glimpse/releases/download/v${version}/glimpse-${version}.tar.xz";
+    sha256 = "03gb1lavgvxfcsczxi53c266zn39pz1v8yspnjlz98yrzxz6n25i";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig
+    intltool
+    gettext
+    wrapPython
+  ];
+
+  buildInputs = [
+    babl
+    gegl
+    gtk2
+    glib
+    gdk-pixbuf
+    pango
+    cairo
+    gexiv2
+    harfbuzz
+    isocodes
+    freetype
+    fontconfig
+    lcms
+    libpng
+    libjpeg
+    poppler
+    poppler_data
+    libtiff
+    openexr
+    libmng
+    librsvg
+    libwmf
+    zlib
+    libzip
+    ghostscript
+    aalib
+    shared-mime-info
+    libwebp
+    libheif
+    python
+    pygtk
+    libexif
+    xorg.libXpm
+    glib-networking
+    libmypaint
+    mypaint-brushes1
+  ] ++ lib.optionals stdenv.isDarwin [
+    AppKit
+    Cocoa
+    gtk-mac-integration-gtk2
+  ] ++ lib.optionals stdenv.isLinux [
+    libgudev
+  ];
+
+  # needed by gimp-2.0.pc
+  propagatedBuildInputs = [
+    gegl
+  ];
+
+  pythonPath = [ pygtk ];
+
+  # Check if librsvg was built with --disable-pixbuf-loader.
+  PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${librsvg}/${gdk-pixbuf.moduleDir}";
+
+  preConfigure = ''
+    # The check runs before glib-networking is registered
+    export GIO_EXTRA_MODULES="${glib-networking}/lib/gio/modules:$GIO_EXTRA_MODULES"
+  '';
+
+  patches = [
+    # to remove compiler from the runtime closure, reference was retained via
+    # gimp --version --verbose output
+    (substituteAll {
+      src = ./remove-cc-reference.patch;
+      cc_version = stdenv.cc.cc.name;
+    })
+  ];
+
+  postFixup = ''
+    wrapPythonProgramsIn $out/lib/glimpse/${passthru.majorVersion}/plug-ins/
+    wrapProgram $out/bin/glimpse-${lib.versions.majorMinor version} \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+  '';
+
+  passthru = rec {
+    # The declarations for `glimpse-with-plugins` wrapper,
+    # used for determining plug-in installation paths
+    majorVersion = "2.0";
+    targetPluginDir = "lib/glimpse/${majorVersion}/plug-ins";
+    targetScriptDir = "share/glimpse/${majorVersion}/scripts";
+
+    # probably its a good idea to use the same gtk in plugins ?
+    gtk = gtk2;
+  };
+
+  configureFlags = [
+    "--without-webkit" # old version is required
+    "--with-bug-report-url=https://github.com/NixOS/nixpkgs/issues/new"
+    "--with-icc-directory=/run/current-system/sw/share/color/icc"
+    # fix libdir in pc files (${exec_prefix} needs to be passed verbatim)
+    "--libdir=\${exec_prefix}/lib"
+  ];
+
+  # on Darwin,
+  # test-eevl.c:64:36: error: initializer element is not a compile-time constant
+  doCheck = !stdenv.isDarwin;
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Fork of the GNU Image Manipulation Program";
+    homepage = "https://glimpse-editor.org";
+    maintainers = with maintainers; [ ashkitten ];
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/graphics/glimpse/plugins/default.nix b/pkgs/applications/graphics/glimpse/plugins/default.nix
new file mode 100644
index 000000000000..5cb7fc5c12e8
--- /dev/null
+++ b/pkgs/applications/graphics/glimpse/plugins/default.nix
@@ -0,0 +1,260 @@
+# install these packages into your profile. Then add
+# ~/.nix-profile/glimpse-version-plugins to your plugin list you can find at
+# preferences -> Folders -> Plug-ins
+# same applies for the scripts
+
+{ config, pkgs, glimpse }:
+let
+  inherit (pkgs) stdenv fetchurl pkgconfig intltool glib fetchFromGitHub;
+  inherit (glimpse) targetPluginDir targetScriptDir;
+
+  pluginDerivation = a: let
+    name = a.name or "${a.pname}-${a.version}";
+  in
+    stdenv.mkDerivation (
+      {
+        prePhases = "extraLib";
+        extraLib = ''
+          installScripts(){
+            mkdir -p $out/${targetScriptDir}/${name};
+            for p in "$@"; do cp "$p" -r $out/${targetScriptDir}/${name}; done
+          }
+          installPlugins(){
+            mkdir -p $out/${targetPluginDir}/${name};
+            for p in "$@"; do cp "$p" -r $out/${targetPluginDir}/${name}; done
+          }
+        '';
+      }
+      // a
+      // {
+        name = "glimpse-plugin-${name}";
+        buildInputs = [ glimpse glimpse.gtk glib ] ++ (a.buildInputs or []);
+        nativeBuildInputs = [ pkgconfig intltool ] ++ (a.nativeBuildInputs or []);
+      }
+    );
+
+  scriptDerivation = { src, ... }@attrs: pluginDerivation (
+    {
+      phases = [ "extraLib" "installPhase" ];
+      installPhase = "installScripts ${src}";
+    } // attrs
+  );
+
+in
+
+stdenv.lib.makeScope pkgs.newScope (
+  self: with self; {
+    gap = pluginDerivation {
+      /* menu:
+         Video
+      */
+      name = "gap-2.6.0";
+      src = fetchurl {
+        url = https://ftp.gimp.org/pub/gimp/plug-ins/v2.6/gap/gimp-gap-2.6.0.tar.bz2;
+        sha256 = "1jic7ixcmsn4kx2cn32nc5087rk6g8xsrz022xy11yfmgvhzb0ql";
+      };
+      NIX_LDFLAGS = [ "-lm" ];
+      patchPhase = ''
+        sed -e 's,^\(GIMP_PLUGIN_DIR=\).*,\1'"$out/${glimpse.name}-plugins", \
+         -e 's,^\(GIMP_DATA_DIR=\).*,\1'"$out/share/${glimpse.name}", -i configure
+      '';
+      hardeningDisable = [ "format" ];
+      meta = with stdenv.lib; {
+        description = "The GIMP Animation Package";
+        homepage = https://www.gimp.org;
+        # The main code is given in GPLv3, but it has ffmpeg in it, and I think ffmpeg license
+        # falls inside "free".
+        license = with licenses; [ gpl3 free ];
+      };
+    };
+
+    fourier = pluginDerivation rec {
+      /* menu:
+         Filters/Generic/FFT Forward
+         Filters/Generic/FFT Inverse
+      */
+      name = "fourier-0.4.3";
+      buildInputs = with pkgs; [ fftw ];
+
+      src = fetchurl {
+        url = "https://www.lprp.fr/files/old-web/soft/gimp/${name}.tar.gz";
+        sha256 = "0mf7f8vaqs2madx832x3kcxw3hv3w3wampvzvaps1mkf2kvrjbsn";
+      };
+
+      installPhase = "installPlugins fourier";
+
+      meta = with stdenv.lib; {
+        description = "GIMP plug-in to do the fourier transform";
+        homepage = "https://people.via.ecp.fr/~remi/soft/gimp/gimp_plugin_en.php3#fourier";
+        license = with licenses; [ gpl3Plus ];
+      };
+    };
+
+    focusblur = pluginDerivation rec {
+      /* menu:
+         Blur/Focus Blur
+      */
+      name = "focusblur-3.2.6";
+      buildInputs = with pkgs; [ fftwSinglePrec ];
+      patches = [ ./patches/focusblur-glib.patch ];
+      postInstall = "fail";
+      installPhase = "installPlugins src/focusblur";
+      src = fetchurl {
+        url = "http://registry.gimp.org/files/${name}.tar.bz2";
+        sha256 = "1gqf3hchz7n7v5kpqkhqh8kwnxbsvlb5cr2w2n7ngrvl56f5xs1h";
+      };
+      meta.broken = true;
+    };
+
+    resynthesizer = pluginDerivation rec {
+      /* menu:
+        Edit/Fill with pattern seamless...
+        Filters/Enhance/Heal selection...
+        Filters/Enhance/Heal transparency...
+        Filters/Enhance/Sharpen by synthesis...
+        Filters/Enhance/Uncrop...
+        Filters/Map/Style...
+        Filters/Render/Texture...
+      */
+      pname = "resynthesizer";
+      version = "2.0.3";
+      buildInputs = with pkgs; [ fftw ];
+      nativeBuildInputs = with pkgs; [ autoreconfHook ];
+      configureFlags = [ "--libdir=${placeholder "out"}/lib/glimpse/2.0" ];
+      makeFlags = [ "GIMP_LIBDIR=${placeholder "out"}/lib/glimpse/2.0" ];
+      src = fetchFromGitHub {
+        owner = "bootchk";
+        repo = "resynthesizer";
+        rev = "v${version}";
+        sha256 = "1jwc8bhhm21xhrgw56nzbma6fwg59gc8anlmyns7jdiw83y0zx3j";
+      };
+    };
+
+    texturize = pluginDerivation {
+      name = "texturize-2.2.2017-07-28";
+      src = fetchFromGitHub {
+        owner = "lmanul";
+        repo = "gimp-texturize";
+        rev = "de4367f71e40fe6d82387eaee68611a80a87e0e1";
+        sha256 = "1zzvbczly7k456c0y6s92a1i8ph4ywmbvdl8i4rcc29l4qd2z8fw";
+      };
+      installPhase = "installPlugins src/texturize";
+      meta.broken = true; # https://github.com/lmanul/gimp-texturize/issues/1
+    };
+
+    waveletSharpen = pluginDerivation {
+      /* menu:
+        Filters/Enhance/Wavelet sharpen
+      */
+      name = "wavelet-sharpen-0.1.2";
+      NIX_LDFLAGS = [ "-lm" ];
+      src = fetchurl {
+        url = http://registry.gimp.org/files/wavelet-sharpen-0.1.2.tar.gz;
+        sha256 = "0vql1k67i21g5ivaa1jh56rg427m0icrkpryrhg75nscpirfxxqw";
+      };
+      installPhase = "installPlugins src/wavelet-sharpen"; # TODO translations are not copied .. How to do this on nix?
+    };
+
+    lqrPlugin = pluginDerivation {
+      /* menu:
+         Layer/Liquid Rescale
+      */
+      name = "lqr-plugin-0.6.1";
+      buildInputs = with pkgs; [ liblqr1 ];
+      src = fetchurl {
+        url = http://registry.gimp.org/files/gimp-lqr-plugin-0.6.1.tar.bz2;
+        sha256 = "00hklkpcimcbpjly4rjhfipaw096cpy768g9wixglwrsyqhil7l9";
+      };
+      #postInstall = ''mkdir -p $out/nix-support; echo "${liblqr1}" > "$out/nix-support/propagated-user-env-packages"'';
+      installPhase = "installPlugins src/gimp-lqr-plugin";
+    };
+
+    gmic = pkgs.gmic-qt.override {
+      variant = "gimp";
+      gimp = glimpse;
+    };
+
+    ufraw = (
+      pkgs.ufraw.override {
+        gimp = glimpse;
+      }
+    ).gimpPlugin;
+
+    gimplensfun = pluginDerivation rec {
+      version = "unstable-2018-10-21";
+      name = "gimplensfun-${version}";
+
+      src = fetchFromGitHub {
+        owner = "seebk";
+        repo = "GIMP-Lensfun";
+        rev = "1c5a5c1534b5faf098b7441f8840d22835592f17";
+        sha256 = "1jj3n7spkjc63aipwdqsvq9gi07w13bb1v8iqzvxwzld2kxa3c8w";
+      };
+
+      buildInputs = with pkgs; [ lensfun gexiv2 ];
+
+      installPhase = "
+      installPlugins gimp-lensfun
+    ";
+
+      meta = {
+        description = "GIMP plugin to correct lens distortion using the lensfun library and database";
+
+        homepage = http://lensfun.sebastiankraft.net/;
+
+        license = stdenv.lib.licenses.gpl3Plus;
+        maintainers = [];
+        platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux;
+      };
+    };
+
+    /* =============== simple script files ==================== */
+
+    # also have a look at enblend-enfuse in all-packages.nix
+    exposureBlend = scriptDerivation {
+      name = "exposure-blend";
+      src = fetchurl {
+        url = http://tir.astro.utoledo.edu/jdsmith/code/eb/exposure-blend.scm;
+        sha256 = "1b6c9wzpklqras4wwsyw3y3jp6fjmhnnskqiwm5sabs8djknfxla";
+      };
+      meta.broken = true;
+    };
+
+    lightning = scriptDerivation {
+      name = "Lightning";
+      src = fetchurl {
+        url = http://registry.gimp.org/files/Lightning.scm;
+        sha256 = "c14a8f4f709695ede3f77348728a25b3f3ded420da60f3f8de3944b7eae98a49";
+      };
+    };
+
+    /* space in name trouble ?
+
+    rainbowPlasma = scriptDerivation {
+      # http://registry.gimp.org/node/164
+      name = "rainbow-plasma";
+      src = fetchurl {
+        url = "http://registry.gimp.org/files/Rainbow Plasma.scm";
+        sha256 = "34308d4c9441f9e7bafa118af7ec9540f10ea0df75e812e2f3aa3fd7b5344c23";
+        name = "Rainbow-Plasma.scm"; # nix doesn't like spaces, does it?
+      };
+    };
+    */
+
+    /* doesn't seem to be working :-(
+    lightningGate = scriptDerivation {
+      # http://registry.gimp.org/node/153
+      name = "lightning-gate";
+      src = fetchurl {
+        url = http://registry.gimp.org/files/LightningGate.scm;
+        sha256 = "181w1zi9a99kn2mfxjp43wkwcgw5vbb6iqjas7a9mhm8p04csys2";
+      };
+    };
+    */
+
+  } // stdenv.lib.optionalAttrs (config.allowAliases or true) {
+
+    resynthesizer2 = resynthesizer;
+
+  }
+)
diff --git a/pkgs/applications/graphics/glimpse/plugins/patches/focusblur-glib.patch b/pkgs/applications/graphics/glimpse/plugins/patches/focusblur-glib.patch
new file mode 100644
index 000000000000..b1079ab36604
--- /dev/null
+++ b/pkgs/applications/graphics/glimpse/plugins/patches/focusblur-glib.patch
@@ -0,0 +1,200 @@
+ls diff --git focusblur-3.2.6/src/aaa.h focusblur-3.2.6/src/aaa.h
+index 4a6d90b..c74cab2 100644
+--- focusblur-3.2.6/src/aaa.h
++++ focusblur-3.2.6/src/aaa.h
+@@ -19,8 +19,7 @@
+ #ifndef __AAA_H__
+ #define __AAA_H__
+ 
+-#include <glib/gmacros.h>
+-#include <glib/gtypes.h>
++#include <glib.h>
+ 
+ 
+ G_BEGIN_DECLS
+diff --git focusblur-3.2.6/src/brush.h focusblur-3.2.6/src/brush.h
+index 685b253..8778fec 100644
+--- focusblur-3.2.6/src/brush.h
++++ focusblur-3.2.6/src/brush.h
+@@ -22,7 +22,7 @@
+ #ifndef __FOCUSBLUR_BRUSH_H__
+ #define __FOCUSBLUR_BRUSH_H__
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ #include "focusblurtypes.h"
+ 
+ G_BEGIN_DECLS
+diff --git focusblur-3.2.6/src/depthmap.h focusblur-3.2.6/src/depthmap.h
+index 78f5e99..baee540 100644
+--- focusblur-3.2.6/src/depthmap.h
++++ focusblur-3.2.6/src/depthmap.h
+@@ -22,7 +22,7 @@
+ #ifndef __FOCUSBLUR_DEPTHMAP_H__
+ #define __FOCUSBLUR_DEPTHMAP_H__
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ 
+ #include "focusblurtypes.h"
+ #include "focusblurenums.h"
+diff --git focusblur-3.2.6/src/diffusion.h focusblur-3.2.6/src/diffusion.h
+index 07ffe4b..3c1e4b9 100644
+--- focusblur-3.2.6/src/diffusion.h
++++ focusblur-3.2.6/src/diffusion.h
+@@ -23,7 +23,7 @@
+ #define __FOCUSBLUR_DIFFUSION_H__
+ 
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ 
+ #include "focusblur.h"
+ #include "focusblurtypes.h"
+diff --git focusblur-3.2.6/src/fftblur.h focusblur-3.2.6/src/fftblur.h
+index 124bcba..cd809fa 100644
+--- focusblur-3.2.6/src/fftblur.h
++++ focusblur-3.2.6/src/fftblur.h
+@@ -23,8 +23,7 @@
+ #define __FOCUSBLUR_FFTBLUR_H__
+ 
+ 
+-#include <glib/gmacros.h>
+-#include <glib/gtypes.h>
++#include <glib.h>
+ #include <libgimpwidgets/gimpwidgetstypes.h>
+ 
+ #include "focusblurparam.h"
+diff --git focusblur-3.2.6/src/fftblurbuffer.h focusblur-3.2.6/src/fftblurbuffer.h
+index b34d682..42e6380 100644
+--- focusblur-3.2.6/src/fftblurbuffer.h
++++ focusblur-3.2.6/src/fftblurbuffer.h
+@@ -28,8 +28,7 @@
+ #endif
+ #include <fftw3.h>
+ 
+-#include <glib/gmacros.h>
+-#include <glib/gtypes.h>
++#include <glib.h>
+ #include <gtk/gtkstyle.h>
+ #include <libgimp/gimptypes.h>
+ #include <libgimpwidgets/gimpwidgetstypes.h>
+diff --git focusblur-3.2.6/src/fftblurproc.h focusblur-3.2.6/src/fftblurproc.h
+index 495572d..10a34f4 100644
+--- focusblur-3.2.6/src/fftblurproc.h
++++ focusblur-3.2.6/src/fftblurproc.h
+@@ -23,8 +23,7 @@
+ #define __FOCUSBLUR_FFTBLUR_PROC_H__
+ 
+ 
+-#include <glib/gmacros.h>
+-#include <glib/gtypes.h>
++#include <glib.h>
+ 
+ #include "focusblurtypes.h"
+ 
+diff --git focusblur-3.2.6/src/focusblur.h focusblur-3.2.6/src/focusblur.h
+index 54ca40a..d7e13a6 100644
+--- focusblur-3.2.6/src/focusblur.h
++++ focusblur-3.2.6/src/focusblur.h
+@@ -22,7 +22,7 @@
+ #ifndef __FOCUSBLUR_H__
+ #define __FOCUSBLUR_H__
+ 
+-#include <glib/gmacros.h>
++#include <glib.h>
+ 
+ G_BEGIN_DECLS
+ 
+diff --git focusblur-3.2.6/src/focusblurparam.h focusblur-3.2.6/src/focusblurparam.h
+index 64c887b..32865b4 100644
+--- focusblur-3.2.6/src/focusblurparam.h
++++ focusblur-3.2.6/src/focusblurparam.h
+@@ -22,8 +22,7 @@
+ #ifndef __FOCUSBLUR_PARAM_H__
+ #define __FOCUSBLUR_PARAM_H__
+ 
+-#include <glib/gmacros.h>
+-#include <glib/gtypes.h>
++#include <glib.h>
+ #include <gtk/gtkstyle.h>
+ #include <libgimp/gimptypes.h>
+ 
+diff --git focusblur-3.2.6/src/focusblurstock.h focusblur-3.2.6/src/focusblurstock.h
+index 15f3603..cfc0567 100644
+--- focusblur-3.2.6/src/focusblurstock.h
++++ focusblur-3.2.6/src/focusblurstock.h
+@@ -22,7 +22,7 @@
+ #ifndef __FOCUSBLUR_STOCK_H__
+ #define __FOCUSBLUR_STOCK_H__
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ 
+ G_BEGIN_DECLS
+ 
+diff --git focusblur-3.2.6/src/focusblurtypes.h focusblur-3.2.6/src/focusblurtypes.h
+index 0954c60..1531c84 100644
+--- focusblur-3.2.6/src/focusblurtypes.h
++++ focusblur-3.2.6/src/focusblurtypes.h
+@@ -22,7 +22,7 @@
+ #ifndef __FOCUSBLUR_TYPES_H__
+ #define __FOCUSBLUR_TYPES_H__
+ 
+-#include <glib/gmacros.h>
++#include <glib.h>
+ 
+ 
+ G_BEGIN_DECLS
+diff --git focusblur-3.2.6/src/interface.h focusblur-3.2.6/src/interface.h
+index 6defd27..e819c60 100644
+--- focusblur-3.2.6/src/interface.h
++++ focusblur-3.2.6/src/interface.h
+@@ -22,7 +22,7 @@
+ #ifndef __FOCUSBLUR_INTERFACE_H__
+ #define __FOCUSBLUR_INTERFACE_H__
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ 
+ #include "focusblurtypes.h"
+ 
+diff --git focusblur-3.2.6/src/render.h focusblur-3.2.6/src/render.h
+index febbd24..a501f1e 100644
+--- focusblur-3.2.6/src/render.h
++++ focusblur-3.2.6/src/render.h
+@@ -24,7 +24,7 @@
+ 
+ #include "config.h"
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ //#include <libgimp/gimp.h>
+ #include <libgimp/gimpui.h>
+ 
+diff --git focusblur-3.2.6/src/shine.h focusblur-3.2.6/src/shine.h
+index c5a3621..86b4c09 100644
+--- focusblur-3.2.6/src/shine.h
++++ focusblur-3.2.6/src/shine.h
+@@ -22,7 +22,7 @@
+ #ifndef __FOCUSBLUR_SHINE_H__
+ #define __FOCUSBLUR_SHINE_H__
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ #include <libgimp/gimptypes.h>
+ 
+ #include "focusblurtypes.h"
+diff --git focusblur-3.2.6/src/source.h focusblur-3.2.6/src/source.h
+index 50d34ca..8eec35c 100644
+--- focusblur-3.2.6/src/source.h
++++ focusblur-3.2.6/src/source.h
+@@ -24,7 +24,7 @@
+ 
+ #include "config.h"
+ 
+-#include <glib/gtypes.h>
++#include <glib.h>
+ #include <libgimp/gimptypes.h>
+ 
+ #include "focusblurtypes.h"
diff --git a/pkgs/applications/graphics/glimpse/remove-cc-reference.patch b/pkgs/applications/graphics/glimpse/remove-cc-reference.patch
new file mode 100644
index 000000000000..0d6a87000ccd
--- /dev/null
+++ b/pkgs/applications/graphics/glimpse/remove-cc-reference.patch
@@ -0,0 +1,13 @@
+diff --git a/app/gimp-version.c b/app/gimp-version.c
+index 12605c6..a9083da 100644
+--- a/app/gimp-version.c
++++ b/app/gimp-version.c
+@@ -203,7 +203,7 @@ gimp_version (gboolean be_verbose,
+       lib_versions = gimp_library_versions (localized);
+       verbose_info = g_strdup_printf ("git-describe: %s\n"
+                                       "C compiler:\n%s\n%s",
+-                                      GIMP_GIT_VERSION, CC_VERSION,
++                                      GIMP_GIT_VERSION, "@cc_version@",
+                                       lib_versions);
+       g_free (lib_versions);
+ 
diff --git a/pkgs/applications/graphics/glimpse/wrapper.nix b/pkgs/applications/graphics/glimpse/wrapper.nix
new file mode 100644
index 000000000000..de577fd2e333
--- /dev/null
+++ b/pkgs/applications/graphics/glimpse/wrapper.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, symlinkJoin, glimpse, makeWrapper, glimpsePlugins, gnome3, plugins ? null }:
+
+let
+  allPlugins = lib.filter (pkg: lib.isDerivation pkg && !pkg.meta.broken or false) (lib.attrValues glimpsePlugins);
+  selectedPlugins = if plugins == null then allPlugins else plugins;
+  extraArgs = map (x: x.wrapArgs or "") selectedPlugins;
+  versionBranch = stdenv.lib.versions.majorMinor glimpse.version;
+
+in
+symlinkJoin {
+  name = "glimpse-with-plugins-${glimpse.version}";
+
+  paths = [ glimpse ] ++ selectedPlugins;
+
+  buildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    for each in glimpse-${versionBranch} glimpse-console-${versionBranch}; do
+      wrapProgram $out/bin/$each \
+        --set GIMP2_PLUGINDIR "$out/lib/glimpse/2.0" \
+        --set GIMP2_DATADIR "$out/share/glimpse/2.0" \
+        --prefix GTK_PATH : "${gnome3.gnome-themes-extra}/lib/gtk-2.0" \
+        ${toString extraArgs}
+    done
+    set +x
+    for each in glimpse glimpse-console; do
+      ln -sf "$each-${versionBranch}" $out/bin/$each
+    done
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2d00c29be5e..42087dcb43bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19399,6 +19399,18 @@ in
 
   gimpPlugins = recurseIntoAttrs (callPackage ../applications/graphics/gimp/plugins {});
 
+  glimpse = callPackage ../applications/graphics/glimpse {
+    gegl = gegl_0_4;
+    lcms = lcms2;
+    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
+  };
+
+  glimpse-with-plugins = callPackage ../applications/graphics/glimpse/wrapper.nix {
+    plugins = null; # All packaged plugins enabled, if not explicit plugin list supplied
+  };
+
+  glimpsePlugins = recurseIntoAttrs (callPackage ../applications/graphics/glimpse/plugins {});
+
   girara = callPackage ../applications/misc/girara {
     gtk = gtk3;
   };
