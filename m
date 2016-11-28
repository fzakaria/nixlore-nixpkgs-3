From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matplotlib: Fix TkAgg
Date: Mon, 28 Nov 2016 17:40:33 +0000
Message-ID: <20775.patch.a6f741d91c7b@nixpkgs.nixlore.dev>
In-Reply-To: <20775@nixpkgs.nixlore.dev>
References: <20775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20775/commits/a6f741d91c7b19e1a389893def25d979d996c19f
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for TkAgg was broken due to the package `tk` being split into
multiple outputs: The setup script was unable to locate the tk headers.

This patch fixes that by passing the include path from `tk.dev`
explicitly
---
 .../python-modules/matplotlib/default.nix     | 69 +++++++++++++++----
 1 file changed, 54 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 912afd3b16da..c63ff9ce8e15 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python, buildPythonPackage, pycairo, isPy3k
+{ stdenv, fetchurl, writeText, python, buildPythonPackage, pycairo, isPy3k
 , which, cycler, dateutil, nose, numpy, pyparsing, sphinx, tornado
 , freetype, libpng, pkgconfig, mock, pytz, pygobject3
 , enableGhostscript ? false, ghostscript ? null, gtk3
@@ -16,6 +16,58 @@ assert enableTk -> (tcl != null)
                 && (libX11 != null)
                 ;
 
+let
+  # Matplotlib tries to find Tcl/Tk by opening a Tk window and asking the
+  # corresponding interpreter object for its library paths. This fails if
+  # `$DISPLAY` is not set. The fallback option assumes that Tcl/Tk are both
+  # installed under the same path which is not true in Nix.
+  # With the following patch we just hard-code these paths into the install
+  # script.
+  tclTkPatch = writeText "tcl_tk.patch" ''
+    --- a/setupext.py
+    +++ b/setupext.py
+    @@ -1480,11 +1480,11 @@ class BackendTkAgg(OptionalBackendPackage):
+             return tcl_lib, tcl_inc, 'tcl' + tk_ver, tk_lib, tk_inc, 'tk' + tk_ver
+
+         def hardcoded_tcl_config(self):
+    -        tcl_inc = "/usr/local/include"
+    -        tk_inc = "/usr/local/include"
+    -        tcl_lib = "/usr/local/lib"
+    -        tk_lib = "/usr/local/lib"
+    -        return tcl_lib, tcl_inc, 'tcl', tk_lib, tk_inc, 'tk'
+    +        tcl_inc = "${tcl}/include"
+    +        tk_inc = "${tk.dev}/include"
+    +        tcl_lib = "${tcl}/lib"
+    +        tk_lib = "${tk}/lib"
+    +        return tcl_lib, tcl_inc, '${tcl.libPrefix}', tk_lib, tk_inc, '${tk.libPrefix}'
+
+         def add_flags(self, ext):
+             if sys.platform == 'win32':
+    @@ -1558,19 +1558,8 @@ class BackendTkAgg(OptionalBackendPackage):
+                 #   3. Use some hardcoded locations that seem to work on a lot
+                 #      of distros.
+
+    -            # Query Tcl/Tk system for library paths and version string
+    -            try:
+    -                tcl_lib_dir, tk_lib_dir, tk_ver = self.query_tcltk()
+    -            except:
+    -                tk_ver = '''
+    -                result = self.hardcoded_tcl_config()
+    -            else:
+    -                result = self.parse_tcl_config(tcl_lib_dir, tk_lib_dir)
+    -                if result is None:
+    -                    result = self.guess_tcl_config(
+    -                        tcl_lib_dir, tk_lib_dir, tk_ver)
+    -                    if result is None:
+    -                        result = self.hardcoded_tcl_config()
+    +            # Always use hardcoded locations in Nix
+    +            result = self.hardcoded_tcl_config()
+
+                 # Add final versions of directories and libraries to ext lists
+                 (tcl_lib_dir, tcl_inc_dir, tcl_lib,
+  '';
+in
+
 buildPythonPackage rec {
   name = "matplotlib-${version}";
   version = "1.5.1";
@@ -44,22 +96,9 @@ buildPythonPackage rec {
 
   patches =
     [ ./basedirlist.patch ] ++
+    stdenv.lib.optionals enableTk [ tclTkPatch ] ++
     stdenv.lib.optionals stdenv.isDarwin [ ./darwin-stdenv.patch ];
 
-  # Matplotlib tries to find Tcl/Tk by opening a Tk window and asking the
-  # corresponding interpreter object for its library paths. This fails if
-  # `$DISPLAY` is not set. The fallback option assumes that Tcl/Tk are both
-  # installed under the same path which is not true in Nix.
-  # With the following patch we just hard-code these paths into the install
-  # script.
-  postPatch =
-    let
-      inherit (stdenv.lib.strings) substring;
-      tcl_tk_cache = ''"${tk}/lib", "${tcl}/lib", "${substring 0 3 tk.version}"'';
-    in
-    stdenv.lib.optionalString enableTk
-      "sed -i '/self.tcl_tk_cache = None/s|None|${tcl_tk_cache}|' setupext.py";
-
   checkPhase = ''
     ${python.interpreter} tests.py
   '';
