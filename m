From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxPython_4_0 is not built for darwin
Date: Wed, 02 Sep 2020 22:32:04 +0000
Message-ID: <86040.c686062981@nixpkgs.nixlore.dev>
In-Reply-To: <86040@nixpkgs.nixlore.dev>
References: <86040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86040#issuecomment-686062981
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on 10.14.6. My best take so far was to use `wxmac` and adapt other Darwin requirements.

diff against master
```diff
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
```
Unfortunately it does not build with the same errors as for the [homebrew maintainers](https://github.com/Homebrew/homebrew-core/pull/45337).
