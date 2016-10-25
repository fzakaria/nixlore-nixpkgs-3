From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.matplotlib: put tests in separate output
Date: Tue, 25 Oct 2016 20:36:49 +0000
Message-ID: <19870.patch.62feba089ecd@nixpkgs.nixlore.dev>
In-Reply-To: <19870@nixpkgs.nixlore.dev>
References: <19870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19870/commits/62feba089ecd368b821d92992bd493935e7d789d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since that saves 50 MB (see #12218).
---
 .../python-modules/matplotlib/default.nix      | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 5ba813deba60..9cf52ee3625e 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -6,6 +6,7 @@
 , enableGtk3 ? false, cairo
 , enableTk ? false, tcl ? null, tk ? null, tkinter ? null, libX11 ? null
 , Cocoa, Foundation, CoreData, cf-private, libobjc, libcxx
+, glibcLocales
 }:
 
 assert enableGhostscript -> ghostscript != null;
@@ -28,8 +29,9 @@ buildPythonPackage rec {
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
 
   XDG_RUNTIME_DIR = "/tmp";
+  LC_ALL="en_US.UTF-8";
 
-  buildInputs = [ python which sphinx stdenv ]
+  buildInputs = [ python which sphinx stdenv glibcLocales ]
     ++ stdenv.lib.optional enableGhostscript ghostscript
     ++ stdenv.lib.optionals stdenv.isDarwin [ Cocoa Foundation CoreData
                                               cf-private libobjc ];
@@ -61,12 +63,9 @@ buildPythonPackage rec {
       "sed -i '/self.tcl_tk_cache = None/s|None|${tcl_tk_cache}|' setupext.py";
 
   checkPhase = ''
-    ${python.interpreter} tests.py
-  '';
+    ${python.interpreter} tests.py --no-network
 
-  # The entry point for running tests, tests.py, is not included in the release.
-  # https://github.com/matplotlib/matplotlib/issues/6017
-  doCheck = false;
+  '';
 
   prePatch = ''
     # Failing test: ERROR: matplotlib.tests.test_style.test_use_url
@@ -77,6 +76,13 @@ buildPythonPackage rec {
     sed -i 's/test_invisible_Line_rendering/noop/' lib/matplotlib/tests/test_lines.py
   '';
 
+  postFixup = ''
+    mkdir -p $tests/${python.sitePackages}/matplotlib/tests
+    mv $out/${python.sitePackages}/matplotlib/tests $tests/${python.sitePackages}/matplotlib/
+  '';
+
+  outputs = [ "out" "tests" ];
+
   meta = with stdenv.lib; {
     description = "Python plotting library, making publication quality plots";
     homepage    = "http://matplotlib.sourceforge.net/";
