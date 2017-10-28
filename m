From: "Yellow Ghost" <ylwghst@onionmail.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wxwidgets: fix assertion using hide in destroy
Date: Sat, 28 Oct 2017 21:46:47 +0000
Message-ID: <30909.patch.8cbf83e744c8@nixpkgs.nixlore.dev>
In-Reply-To: <30909@nixpkgs.nixlore.dev>
References: <30909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30909/commits/8cbf83e744c82c8d4bcdd1b9e4fda533de53d30a
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/wxwidgets/2.8/default.nix       | 12 ++++--
 .../fix_assertion_using_hide_in_destroy.diff  | 43 -------------------
 .../libraries/wxwidgets/2.9/default.nix       | 16 ++++---
 .../fix_assertion_using_hide_in_destroy.diff  | 43 -------------------
 .../libraries/wxwidgets/3.0/default.nix       | 14 +++---
 .../fix_assertion_using_hide_in_destroy.diff  | 43 -------------------
 6 files changed, 28 insertions(+), 143 deletions(-)
 delete mode 100644 pkgs/development/libraries/wxwidgets/2.8/patches/fix_assertion_using_hide_in_destroy.diff
 delete mode 100644 pkgs/development/libraries/wxwidgets/2.9/patches/fix_assertion_using_hide_in_destroy.diff
 delete mode 100644 pkgs/development/libraries/wxwidgets/3.0/patches/fix_assertion_using_hide_in_destroy.diff

diff --git a/pkgs/development/libraries/wxwidgets/2.8/default.nix b/pkgs/development/libraries/wxwidgets/2.8/default.nix
index 87ec35fc511e..4dec0135940c 100644
--- a/pkgs/development/libraries/wxwidgets/2.8/default.nix
+++ b/pkgs/development/libraries/wxwidgets/2.8/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, gtk2, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
+{ stdenv, fetchurl, fetchpatch, pkgconfig, gtk2, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
 , gstreamer, gst-plugins-base, GConf, libX11, cairo
 , withMesa ? true, mesa_glu ? null, mesa_noglu ? null
 , compat24 ? false, compat26 ? true, unicode ? true,
@@ -22,8 +22,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig ];
 
-  patches = [
-   ./patches/fix_assertion_using_hide_in_destroy.diff
+  patches = let
+    fix17942 = fetchpatch {
+      url = "https://trac.wxwidgets.org/attachment/ticket/17942/fix_assertion_using_hide_in_destroy.diff";
+      sha256 = "1gi6xcq1m3n8ca1dg18mjz17jjrqyr75vvbjxm82dbv8b8gzqwhm";
+    };
+  in
+  [
+    "${fix17942}"
   ];
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/development/libraries/wxwidgets/2.8/patches/fix_assertion_using_hide_in_destroy.diff b/pkgs/development/libraries/wxwidgets/2.8/patches/fix_assertion_using_hide_in_destroy.diff
deleted file mode 100644
index ca9eb8bf612a..000000000000
--- a/pkgs/development/libraries/wxwidgets/2.8/patches/fix_assertion_using_hide_in_destroy.diff
+++ /dev/null
@@ -1,43 +0,0 @@
-commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
-Author: Tim Kosse <tim.kosse@filezilla-project.org>
-Date:   Sat Aug 26 15:37:30 2017 +0200
-
-    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
-
-diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
-index ef693690c5..8d07812031 100644
---- a/src/common/toplvcmn.cpp
-+++ b/src/common/toplvcmn.cpp
-@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
-     // any more as no events will be sent to the hidden window and without idle
-     // events we won't prune wxPendingDelete list and the application won't
-     // terminate
--    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
--                                     end = wxTopLevelWindows.end();
--          i != end;
--          ++i )
--    {
--        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
--        if ( win != this && win->IsShown() )
-+    if ( IsShown() ) {
-+        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
-+                                         end = wxTopLevelWindows.end();
-+              i != end;
-+              ++i )
-         {
--            // there remains at least one other visible TLW, we can hide this
--            // one
--            Hide();
-+            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
-+            if ( win != this && win->IsShown() )
-+            {
-+                // there remains at least one other visible TLW, we can hide this
-+                // one
-+                Hide();
- 
--            break;
-+                break;
-+            }
-         }
-     }
- 
diff --git a/pkgs/development/libraries/wxwidgets/2.9/default.nix b/pkgs/development/libraries/wxwidgets/2.9/default.nix
index cd64dce8f5db..cd0f01273aa8 100644
--- a/pkgs/development/libraries/wxwidgets/2.9/default.nix
+++ b/pkgs/development/libraries/wxwidgets/2.9/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, gtk2, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
+{ stdenv, fetchurl, fetchpatch, pkgconfig, gtk2, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
 , gstreamer, gst-plugins-base, GConf, setfile
 , withMesa ? true, mesa_glu ? null, mesa_noglu ? null
 , compat24 ? false, compat26 ? true, unicode ? true
@@ -9,10 +9,8 @@ assert withMesa -> mesa_glu != null && mesa_noglu != null;
 
 with stdenv.lib;
 
-let
+stdenv.mkDerivation rec {
   version = "2.9.4";
-in
-stdenv.mkDerivation {
   name = "wxwidgets-${version}";
 
   src = fetchurl {
@@ -30,8 +28,14 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs = optional stdenv.isDarwin AGL;
 
-  patches = [
-   ./patches/fix_assertion_using_hide_in_destroy.diff
+  patches = let
+    fix17942 = fetchpatch {
+      url = "https://trac.wxwidgets.org/attachment/ticket/17942/fix_assertion_using_hide_in_destroy.diff";
+      sha256 = "1gi6xcq1m3n8ca1dg18mjz17jjrqyr75vvbjxm82dbv8b8gzqwhm";
+    };
+  in
+  [
+    "${fix17942}"
   ];
 
   configureFlags =
diff --git a/pkgs/development/libraries/wxwidgets/2.9/patches/fix_assertion_using_hide_in_destroy.diff b/pkgs/development/libraries/wxwidgets/2.9/patches/fix_assertion_using_hide_in_destroy.diff
deleted file mode 100644
index ca9eb8bf612a..000000000000
--- a/pkgs/development/libraries/wxwidgets/2.9/patches/fix_assertion_using_hide_in_destroy.diff
+++ /dev/null
@@ -1,43 +0,0 @@
-commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
-Author: Tim Kosse <tim.kosse@filezilla-project.org>
-Date:   Sat Aug 26 15:37:30 2017 +0200
-
-    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
-
-diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
-index ef693690c5..8d07812031 100644
---- a/src/common/toplvcmn.cpp
-+++ b/src/common/toplvcmn.cpp
-@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
-     // any more as no events will be sent to the hidden window and without idle
-     // events we won't prune wxPendingDelete list and the application won't
-     // terminate
--    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
--                                     end = wxTopLevelWindows.end();
--          i != end;
--          ++i )
--    {
--        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
--        if ( win != this && win->IsShown() )
-+    if ( IsShown() ) {
-+        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
-+                                         end = wxTopLevelWindows.end();
-+              i != end;
-+              ++i )
-         {
--            // there remains at least one other visible TLW, we can hide this
--            // one
--            Hide();
-+            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
-+            if ( win != this && win->IsShown() )
-+            {
-+                // there remains at least one other visible TLW, we can hide this
-+                // one
-+                Hide();
- 
--            break;
-+                break;
-+            }
-         }
-     }
- 
diff --git a/pkgs/development/libraries/wxwidgets/3.0/default.nix b/pkgs/development/libraries/wxwidgets/3.0/default.nix
index 3c376e4b648b..dd06c6bcd26a 100644
--- a/pkgs/development/libraries/wxwidgets/3.0/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.0/default.nix
@@ -13,10 +13,8 @@ assert withWebKit -> (if withGtk2 then webkitgtk24x-gtk2 else webkitgtk216x) !=
 
 with stdenv.lib;
 
-let
+stdenv.mkDerivation rec {
   version = "3.0.3.1";
-in
-stdenv.mkDerivation {
   name = "wxwidgets-${version}";
 
   src = fetchFromGitHub {
@@ -37,8 +35,14 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs = optional stdenv.isDarwin AGL;
 
-  patches = [
-    ./patches/fix_assertion_using_hide_in_destroy.diff
+  patches = let
+    fix17942 = fetchpatch {
+      url = "https://trac.wxwidgets.org/attachment/ticket/17942/fix_assertion_using_hide_in_destroy.diff";
+      sha256 = "1gi6xcq1m3n8ca1dg18mjz17jjrqyr75vvbjxm82dbv8b8gzqwhm";
+    };
+  in
+  [
+    "${fix17942}"
   ]
     # "Add support for WebKit2GTK+ in wxWebView". Will be in 3.0.4
     ++ optional (!withGtk2) (fetchpatch {
diff --git a/pkgs/development/libraries/wxwidgets/3.0/patches/fix_assertion_using_hide_in_destroy.diff b/pkgs/development/libraries/wxwidgets/3.0/patches/fix_assertion_using_hide_in_destroy.diff
deleted file mode 100644
index ca9eb8bf612a..000000000000
--- a/pkgs/development/libraries/wxwidgets/3.0/patches/fix_assertion_using_hide_in_destroy.diff
+++ /dev/null
@@ -1,43 +0,0 @@
-commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
-Author: Tim Kosse <tim.kosse@filezilla-project.org>
-Date:   Sat Aug 26 15:37:30 2017 +0200
-
-    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
-
-diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
-index ef693690c5..8d07812031 100644
---- a/src/common/toplvcmn.cpp
-+++ b/src/common/toplvcmn.cpp
-@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
-     // any more as no events will be sent to the hidden window and without idle
-     // events we won't prune wxPendingDelete list and the application won't
-     // terminate
--    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
--                                     end = wxTopLevelWindows.end();
--          i != end;
--          ++i )
--    {
--        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
--        if ( win != this && win->IsShown() )
-+    if ( IsShown() ) {
-+        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
-+                                         end = wxTopLevelWindows.end();
-+              i != end;
-+              ++i )
-         {
--            // there remains at least one other visible TLW, we can hide this
--            // one
--            Hide();
-+            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
-+            if ( win != this && win->IsShown() )
-+            {
-+                // there remains at least one other visible TLW, we can hide this
-+                // one
-+                Hide();
- 
--            break;
-+                break;
-+            }
-         }
-     }
- 
