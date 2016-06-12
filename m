From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] wxWidgets: move wxGTK-* to one wxWidgets folder
Date: Sun, 12 Jun 2016 19:59:06 +0000
Message-ID: <16192.patch.c3e0e9ddd8f0@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/c3e0e9ddd8f0f11c628e732af00f7431712c25c1
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- removes wxmac
- removes wxGTK28, wxGTK29, wxGTK30
- adds "compat28" and "compat30" flags
- add aliases for wxmac, wxGTK28, wxGTK29, wxGTK30
- resolves #16066
---
 .../libraries/wxGTK-2.8/default.nix           | 66 -----------------
 .../libraries/wxGTK-2.9/default.nix           | 62 ----------------
 .../libraries/wxGTK-3.0/default.nix           | 62 ----------------
 .../libraries/wxWidgets/default.nix           | 71 +++++++++++++++++++
 pkgs/development/libraries/wxmac/default.nix  | 70 ------------------
 pkgs/development/libraries/wxmac/wx.patch     | 59 ---------------
 pkgs/top-level/aliases.nix                    |  5 ++
 pkgs/top-level/all-packages.nix               | 25 +++----
 8 files changed, 84 insertions(+), 336 deletions(-)
 delete mode 100644 pkgs/development/libraries/wxGTK-2.8/default.nix
 delete mode 100644 pkgs/development/libraries/wxGTK-2.9/default.nix
 delete mode 100644 pkgs/development/libraries/wxGTK-3.0/default.nix
 create mode 100644 pkgs/development/libraries/wxWidgets/default.nix
 delete mode 100644 pkgs/development/libraries/wxmac/default.nix
 delete mode 100644 pkgs/development/libraries/wxmac/wx.patch

diff --git a/pkgs/development/libraries/wxGTK-2.8/default.nix b/pkgs/development/libraries/wxGTK-2.8/default.nix
deleted file mode 100644
index 7396b7009552..000000000000
--- a/pkgs/development/libraries/wxGTK-2.8/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gtk, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
-, gstreamer, gst_plugins_base, GConf, libX11, cairo
-, withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
-}:
-
-assert withMesa -> mesa != null;
-
-with stdenv.lib;
-
-stdenv.mkDerivation rec {
-  version = "2.8.12.1";
-  name = "wxGTK-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/wxpython/wxPython-src-${version}.tar.bz2";
-    sha256 = "1l1w4i113csv3bd5r8ybyj0qpxdq83lj6jrc5p7cc10mkwyiagqz";
-  };
-
-  buildInputs = [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer gst_plugins_base GConf libX11 cairo ]
-    ++ optional withMesa mesa;
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  hardeningDisable = [ "format" ];
-
-  configureFlags = [
-    "--enable-gtk2"
-    (if compat24 then "--enable-compat24" else "--disable-compat24")
-    (if compat26 then "--enable-compat26" else "--disable-compat26")
-    "--disable-precomp-headers"
-    (if unicode then "--enable-unicode" else "")
-    "--enable-mediactrl"
-    "--enable-graphics_ctx"
-  ] ++ optional withMesa "--with-opengl";
-
-  # These variables are used by configure to find some dependencies.
-  SEARCH_INCLUDE =
-    "${libXinerama.dev}/include ${libSM.dev}/include ${libXxf86vm.dev}/include";
-  SEARCH_LIB =
-    "${libXinerama.out}/lib ${libSM.out}/lib ${libXxf86vm.out}/lib "
-    + optionalString withMesa "${mesa.out}/lib ";
-
-  # Work around a bug in configure.
-  NIX_CFLAGS_COMPILE = [ "-DHAVE_X11_XLIB_H=1" "-lX11" "-lcairo" ];
-
-  preConfigure = "
-    substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
-    substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
-    substituteInPlace configure --replace /usr /no-such-path
-  ";
-
-  postBuild = "(cd contrib/src && make)";
-
-  postInstall = "
-    (cd contrib/src && make install)
-    (cd $out/include && ln -s wx-*/* .)
-  ";
-
-  passthru = {inherit gtk compat24 compat26 unicode;};
-
-  enableParallelBuilding = true;
-  
-  meta = {
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/wxGTK-2.9/default.nix b/pkgs/development/libraries/wxGTK-2.9/default.nix
deleted file mode 100644
index d9f0dcc1b0f4..000000000000
--- a/pkgs/development/libraries/wxGTK-2.9/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gtk, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
-, gstreamer, gst_plugins_base, GConf, setfile
-, withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
-}:
-
-assert withMesa -> mesa != null;
-
-with stdenv.lib;
-
-let
-  version = "2.9.4";
-in
-stdenv.mkDerivation {
-  name = "wxwidgets-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/wxwindows/wxWidgets-${version}.tar.bz2";
-    sha256 = "04jda4bns7cmp7xy68qz112yg0lribpc6xs5k9gilfqcyhshqlvc";
-  };
-
-  buildInputs =
-    [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer
-      gst_plugins_base GConf ]
-    ++ optional withMesa mesa
-    ++ optional stdenv.isDarwin setfile;
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  configureFlags =
-    [ "--enable-gtk2" "--disable-precomp-headers" "--enable-mediactrl"
-      (if compat24 then "--enable-compat24" else "--disable-compat24")
-      (if compat26 then "--enable-compat26" else "--disable-compat26") ]
-    ++ optional unicode "--enable-unicode"
-    ++ optional withMesa "--with-opengl"
-    ++ optionals stdenv.isDarwin
-      # allow building on 64-bit
-      [ "--with-cocoa" "--enable-universal-binaries" ];
-
-  SEARCH_LIB = optionalString withMesa "${mesa}/lib";
-
-  preConfigure = "
-    substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
-    substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
-    substituteInPlace configure --replace /usr /no-such-path
-  " + optionalString stdenv.isDarwin ''
-    substituteInPlace configure --replace \
-      'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
-      'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-  '';
-
-  postInstall = "
-    (cd $out/include && ln -s wx-*/* .)
-  ";
-
-  passthru = {inherit gtk compat24 compat26 unicode;};
-
-  enableParallelBuilding = true;
-  
-  meta = {
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/wxGTK-3.0/default.nix b/pkgs/development/libraries/wxGTK-3.0/default.nix
deleted file mode 100644
index bdb0032a85ae..000000000000
--- a/pkgs/development/libraries/wxGTK-3.0/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gtk, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
-, gstreamer, gst_plugins_base, GConf, setfile
-, withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
-}:
-
-assert withMesa -> mesa != null;
-
-with stdenv.lib;
-
-let
-  version = "3.0.2";
-in
-stdenv.mkDerivation {
-  name = "wxwidgets-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/wxwindows/wxWidgets-${version}.tar.bz2";
-    sha256 = "0paq27brw4lv8kspxh9iklpa415mxi8zc117vbbbhfjgapf7js1l";
-  };
-
-  buildInputs =
-    [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer
-      gst_plugins_base GConf ]
-    ++ optional withMesa mesa
-    ++ optional stdenv.isDarwin setfile;
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  configureFlags =
-    [ "--enable-gtk2" "--disable-precomp-headers" "--enable-mediactrl"
-      (if compat24 then "--enable-compat24" else "--disable-compat24")
-      (if compat26 then "--enable-compat26" else "--disable-compat26") ]
-    ++ optional unicode "--enable-unicode"
-    ++ optional withMesa "--with-opengl"
-    ++ optionals stdenv.isDarwin
-      # allow building on 64-bit
-      [ "--with-cocoa" "--enable-universal-binaries" ];
-
-  SEARCH_LIB = optionalString withMesa "${mesa}/lib";
-
-  preConfigure = "
-    substituteInPlace configure --replace 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
-    substituteInPlace configure --replace 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
-    substituteInPlace configure --replace /usr /no-such-path
-  " + optionalString stdenv.isDarwin ''
-    substituteInPlace configure --replace \
-      'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
-      'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-  '';
-
-  postInstall = "
-    (cd $out/include && ln -s wx-*/* .)
-  ";
-
-  passthru = {inherit gtk compat24 compat26 unicode;};
-
-  enableParallelBuilding = true;
-  
-  meta = {
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/wxWidgets/default.nix b/pkgs/development/libraries/wxWidgets/default.nix
new file mode 100644
index 000000000000..7d608a5d0b7b
--- /dev/null
+++ b/pkgs/development/libraries/wxWidgets/default.nix
@@ -0,0 +1,71 @@
+{ stdenv, fetchFromGitHub, pkgconfig, gtk, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
+, gstreamer, gst_plugins_base, GConf
+, setfile ? null, Cocoa ? null, QuickTime ? null, Kernel ? null, QTKit ? null, rez ? null, derez ? null
+, withMesa ? true, mesa ? null, unicode ? true
+, compat28 ? false, compat30 ? false
+, autoconf
+}:
+
+assert withMesa -> mesa != null;
+
+with stdenv.lib;
+
+let
+  version = "3.1.0";
+in
+stdenv.mkDerivation {
+  name = "wxwidgets-${version}";
+
+  src = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "wxWidgets";
+    rev = "v${version}";
+    sha256 = "14kl1rsngm70v3mbyv1mal15iz2b18k97avjx8jn7s81znha1c7f";
+  };
+
+  buildInputs =
+    [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer
+      gst_plugins_base GConf ]
+    ++ optional withMesa mesa
+    ++ optionals stdenv.isDarwin [ setfile rez derez ];
+
+  propagatedBuildInputs = optionals stdenv.isDarwin [ Cocoa QuickTime Kernel QTKit ];
+
+  nativeBuildInputs = [ pkgconfig autoconf ];
+
+  patchPhase = if stdenv.isDarwin then ''
+    substituteInPlace configure.in --replace "-framework System" -lSystem
+    substituteInPlace build/aclocal/bakefile.m4 --replace /Developer/Tools/SetFile ${setfile}/bin/SetFile
+  '' else "";
+
+  preConfigure = "autoconf -B build/autoconf_prepend-include";
+
+  configureFlags = [
+    "--disable-precomp-headers"
+    "--enable-compat28=${if compat28 then "yes" else "no"}"
+    "--enable-compat30=${if compat30 then "yes" else "no"}"
+    "--with-opengl=${if withMesa then "yes" else "no"}"
+  ]
+    ++ optional unicode "--enable-unicode"
+    ++ optional stdenv.isDarwin "--with-cocoa";
+
+  SEARCH_LIB = optionalString withMesa "${mesa}/lib";
+
+  postInstall = "
+    (cd $out/include && ln -s wx-*/* .)
+  ";
+
+  passthru = {inherit gtk compat30 compat28 unicode;};
+
+  checkPhase = ''
+    ./wx-config --libs
+  '';
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+  
+  meta = {
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/wxmac/default.nix b/pkgs/development/libraries/wxmac/default.nix
deleted file mode 100644
index e5d680501f00..000000000000
--- a/pkgs/development/libraries/wxmac/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ stdenv, fetchurl
-, expat, libiconv, libjpeg, libpng, libtiff, zlib
-, setfile, rez, derez
-, AGL, Cocoa, Kernel, QuickTime
-}:
-
-with stdenv.lib;
-
-stdenv.mkDerivation rec {
-  version = "3.0.2";
-  name = "wxmac-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/wxwindows/wxWidgets-${version}.tar.bz2";
-    sha256 = "346879dc554f3ab8d6da2704f651ecb504a22e9d31c17ef5449b129ed711585d";
-  };
-
-  patches = [ ./wx.patch ];
-
-  buildInputs = [
-    expat libiconv libjpeg libpng libtiff zlib
-    Cocoa Kernel QuickTime setfile rez derez
-  ];
-
-  propagatedBuildInputs = [ AGL ];
-
-  postPatch = ''
-    substituteInPlace configure --replace "-framework System" -lSystem
-  '';
-
-  configureFlags = [
-    "wx_cv_std_libfullpath=/var/empty"
-    "--with-macosx-version-min=10.7"
-    "--enable-unicode"
-    "--with-osx_cocoa"
-    "--enable-std_string"
-    "--enable-display"
-    "--with-opengl"
-    "--with-libjpeg"
-    "--with-libtiff"
-    "--without-liblzma"
-    "--with-libpng"
-    "--with-zlib"
-    "--enable-dnd"
-    "--enable-clipboard"
-    "--enable-webkit"
-    "--enable-svg"
-    "--enable-graphics_ctx"
-    "--enable-controls"
-    "--enable-dataviewctrl"
-    "--with-expat"
-    "--disable-precomp-headers"
-    "--disable-mediactrl"
-  ];
-
-  checkPhase = ''
-    ./wx-config --libs
-  '';
-
-  NIX_CFLAGS_COMPILE = "-Wno-undef";
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    platforms = platforms.darwin;
-    maintainers = [ maintainers.lnl7 ];
-  };
-}
diff --git a/pkgs/development/libraries/wxmac/wx.patch b/pkgs/development/libraries/wxmac/wx.patch
deleted file mode 100644
index 622e22d1fdb4..000000000000
--- a/pkgs/development/libraries/wxmac/wx.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/include/wx/defs.h b/include/wx/defs.h
-index 397ddd7..d128083 100644
---- a/include/wx/defs.h
-+++ b/include/wx/defs.h
-@@ -3169,12 +3169,20 @@ DECLARE_WXCOCOA_OBJC_CLASS(UIImage);
- DECLARE_WXCOCOA_OBJC_CLASS(UIEvent);
- DECLARE_WXCOCOA_OBJC_CLASS(NSSet);
- DECLARE_WXCOCOA_OBJC_CLASS(EAGLContext);
-+DECLARE_WXCOCOA_OBJC_CLASS(UIWebView);
- 
- typedef WX_UIWindow WXWindow;
- typedef WX_UIView WXWidget;
- typedef WX_EAGLContext WXGLContext;
- typedef WX_NSString* WXGLPixelFormat;
- 
-+typedef WX_UIWebView OSXWebViewPtr;
-+
-+#endif
-+
-+#if wxOSX_USE_COCOA_OR_CARBON
-+DECLARE_WXCOCOA_OBJC_CLASS(WebView);
-+typedef WX_WebView OSXWebViewPtr;
- #endif
- 
- #endif /* __WXMAC__ */
-diff --git a/include/wx/html/webkit.h b/include/wx/html/webkit.h
-index 8700367..f805099 100644
---- a/include/wx/html/webkit.h
-+++ b/include/wx/html/webkit.h
-@@ -18,7 +18,6 @@
- #endif
- 
- #include "wx/control.h"
--DECLARE_WXCOCOA_OBJC_CLASS(WebView); 
- 
- // ----------------------------------------------------------------------------
- // Web Kit Control
-@@ -107,7 +106,7 @@ private:
-     wxString m_currentURL;
-     wxString m_pageTitle;
- 
--    WX_WebView m_webView;
-+    OSXWebViewPtr m_webView;
- 
-     // we may use this later to setup our own mouse events,
-     // so leave it in for now.
-diff --git a/include/wx/osx/webview_webkit.h b/include/wx/osx/webview_webkit.h
-index 803f8b0..438e532 100644
---- a/include/wx/osx/webview_webkit.h
-+++ b/include/wx/osx/webview_webkit.h
-@@ -158,7 +158,7 @@ private:
-     wxWindowID m_windowID;
-     wxString m_pageTitle;
- 
--    wxObjCID m_webView;
-+    OSXWebViewPtr m_webView;
- 
-     // we may use this later to setup our own mouse events,
-     // so leave it in for now.
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ee3aaa70b24e..7bc07907699f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -109,6 +109,11 @@ doNotDisplayTwice rec {
   vimprobable2Wrapper = vimprobable2; # added 2015-01
   virtviewer = virt-viewer; # added 2015-12-24
   vorbisTools = vorbis-tools; # added 2016-01-26
+  wxmac = wxWidgets30; # 2016-06-11
+  wxGTK = wxWidgets28; # 2016-06-11
+  wxGTK28 = wxWidgets28; # 2016-06-11
+  wxGTK29 = wxWidgets28; # 2016-06-11
+  wxGTK30 = wxWidgets30; # 2016-06-11
   x11 = xlibsWrapper; # added 2015-09
   xf86_video_nouveau = xorg.xf86videonouveau; # added 2015-09
   xlibs = xorg; # added 2015-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9023d33704c8..264f7885da05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9782,28 +9782,19 @@ in
 
   wvstreams = callPackage ../development/libraries/wvstreams { };
 
-  wxGTK = wxGTK28;
-
-  wxGTK28 = callPackage ../development/libraries/wxGTK-2.8 {
-    inherit (gnome) GConf;
-    withMesa = lib.elem system lib.platforms.mesaPlatforms;
-  };
-
-  wxGTK29 = callPackage ../development/libraries/wxGTK-2.9/default.nix {
+  wxWidgets = callPackage ../development/libraries/wxWidgets/default.nix {
     inherit (gnome) GConf;
-    inherit (darwin.stubs) setfile;
-    withMesa = lib.elem system lib.platforms.mesaPlatforms;
+    inherit (darwin.stubs) setfile rez derez;
+    inherit (darwin.apple_sdk.frameworks) Cocoa QuickTime Kernel QTKit;
+    withMesa = !stdenv.isDarwin && lib.elem system lib.platforms.mesaPlatforms;
   };
 
-  wxGTK30 = callPackage ../development/libraries/wxGTK-3.0/default.nix {
-    inherit (gnome) GConf;
-    inherit (darwin.stubs) setfile;
-    withMesa = lib.elem system lib.platforms.mesaPlatforms;
+  wxWidgets30 = wxWidgets.override {
+    compat30 = true;
   };
 
-  wxmac = callPackage ../development/libraries/wxmac {
-    inherit (darwin.apple_sdk.frameworks) AGL Cocoa Kernel QuickTime;
-    inherit (darwin.stubs) setfile rez derez;
+  wxWidgets28 = wxWidgets.override {
+    compat28 = true;
   };
 
   wtk = callPackage ../development/libraries/wtk { };
