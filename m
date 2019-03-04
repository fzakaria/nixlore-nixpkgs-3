From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rapid-photo-downloader / rawkit: fails to build
Date: Mon, 04 Mar 2019 15:47:54 +0000
Message-ID: <56815.c469301741@nixpkgs.nixlore.dev>
In-Reply-To: <56815@nixpkgs.nixlore.dev>
References: <56815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56815#issuecomment-469301741
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Moving necessary `buildInputs` one by one into `nativeBuildInputs` results in this patch, which build and runs:

```diff
diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
index 36087aa84bb..718246109c1 100644
--- a/pkgs/applications/graphics/rapid-photo-downloader/default.nix
+++ b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, python3Packages
 , file, intltool, gobject-introspection, libgudev
-, udisks, glib, gnome3, gst_all_1, libnotify
-, exiv2, exiftool, qt5, gdk_pixbuf
+, udisks, gexiv2, gst_all_1, libnotify
+, exiftool, gdk_pixbuf
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -23,20 +23,20 @@ python3Packages.buildPythonApplication rec {
       --replace "import problemnotification" "import raphodo.problemnotification"
   '';
 
-  nativeBuildInputs = [ file intltool gobject-introspection ];
-
-  buildInputs = [
-    libgudev
-    udisks
-    glib
-    gnome3.gexiv2
-    gst_all_1.gstreamer
-    libnotify
-    exiv2
+  nativeBuildInputs = [
     exiftool
-    qt5.qtimageformats
+    file
     gdk_pixbuf
-  ] ++ (with python3Packages; [
+    gexiv2
+    gobject-introspection
+    gst_all_1.gstreamer
+    intltool
+    libgudev
+    libnotify
+    udisks
+  ];
+
+  buildInputs = with python3Packages; [
     pyqt5
     pygobject3
     gphoto2
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication rec {
     requests
     colorlog
     pyprind
-  ]);
+  ];
 
   makeWrapperArgs = [
     "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
```

*However* on launch Rapid Photo Downloader complains:

```
ERROR    pymediainfo is installed, but the library libmediainfo appears to be missing
```

...still working on figuring out that one.
