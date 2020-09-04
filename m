From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxPython_4_0 is not built for darwin
Date: Fri, 04 Sep 2020 05:05:58 +0000
Message-ID: <86040.c686909159@nixpkgs.nixlore.dev>
In-Reply-To: <86040@nixpkgs.nixlore.dev>
References: <86040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86040#issuecomment-686909159
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped `wxmac` to 3.0.5.1, added `WebKit` to its `buildInputs`, and it builds! `--enable-webkit` was set, but no dependency specified. That's what caused the missing symbols.

working diff
```diff
diff --git a/pkgs/development/libraries/wxwidgets/3.0/mac.nix b/pkgs/development/libraries/wxwidgets/3.0/mac.nix
index 1b4c6702451..30e30ab2546 100644
--- a/pkgs/development/libraries/wxwidgets/3.0/mac.nix
+++ b/pkgs/development/libraries/wxwidgets/3.0/mac.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchzip, expat, libiconv, libjpeg, libpng, libtiff, zlib
 # darwin only attributes
 , derez, rez, setfile
-, AGL, Cocoa, Kernel
+, AGL, Cocoa, WebKit, Kernel
 }:

 stdenv.mkDerivation rec {
-  version = "3.0.4";
+  version = "3.0.5.1";
   pname = "wxmac";

   src = fetchzip {
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     expat libiconv libjpeg libpng libtiff zlib
     derez rez setfile
-    AGL Cocoa Kernel
+    AGL Cocoa WebKit Kernel
   ];

   postPatch = ''
diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
index 406493362c4..86fa0740876 100644
--- a/pkgs/development/python-modules/wxPython/4.0.nix
+++ b/pkgs/development/python-modules/wxPython/4.0.nix
@@ -9,6 +9,9 @@
 , python
 , doxygen
 , ncurses
+, wxmac
+, darwin
+, libintl
 , wxGTK
 , numpy
 , pillow
@@ -26,8 +29,16 @@ buildPythonPackage rec {

   doCheck = false;

-  nativeBuildInputs = [ pkgconfig which doxygen wxGTK ];
-  buildInputs = [ ncurses wxGTK.gtk ];
+  nativeBuildInputs = [ pkgconfig which doxygen ]
+  ++ (if !stdenv.isDarwin then [ wxGTK ] else [ wxmac ]);
+  buildInputs = [ ncurses libintl ]
+  ++ (if !stdenv.isDarwin
+  then
+    [ wxGTK.gtk ]
+  else
+    with darwin.apple_sdk.frameworks;
+    [ IOKit Carbon Cocoa AudioToolbox OpenGL CoreFoundation ]
+  );

   DOXYGEN = "${doxygen}/bin/doxygen";

@@ -50,7 +61,7 @@ buildPythonPackage rec {
     ${python.interpreter} setup.py install --skip-build --prefix=$out
   '';

-  passthru = { inherit wxGTK; };
+  passthru = { inherit (if !stdenv.isDarwin then wxGTK else wxmac); };


   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1f9b43b1e7..e5f392dc61e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15751,7 +15751,7 @@ in
   };

   wxmac = callPackage ../development/libraries/wxwidgets/3.0/mac.nix {
-    inherit (darwin.apple_sdk.frameworks) AGL Cocoa Kernel;
+    inherit (darwin.apple_sdk.frameworks) AGL Cocoa WebKit Kernel;
     inherit (darwin.stubs) setfile rez derez;
   };
```
I'm not even sure why this works at all. `wxPython` claims they build `wxWidgets` from a `git` submodule, but obviously in this setup we take whatever is supplied through `nix`.

To be pedantic, `wxPython` 4.0.7* is supposed use some specific [commit](https://github.com/wxWidgets/wxWidgets/tree/3b6a9f773a58365a3049d476e2858c355c1267d1) instead of a release, as you can [see here](https://github.com/wxWidgets/Phoenix/tree/wxPython-4.0.7.post2/ext). That commit is *after* 3.0.4 and shortly before 3.0.5. I only skimmed the [diff](https://github.com/wxWidgets/wxWidgets/compare/3b6a9f773a58365a3049d476e2858c355c1267d1...v3.0.5.1), but it sounds and looks like backwards-compatible bug fixes. Opinions on how to proceed? If we follow upstream and choose the intermediate revision, what to specify as the package version?
