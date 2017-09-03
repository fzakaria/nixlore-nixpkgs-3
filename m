From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.bayespy: fix more tests by using unicode locale
Date: Sun, 03 Sep 2017 07:58:51 +0000
Message-ID: <28919.patch.b2d50bdf8731@nixpkgs.nixlore.dev>
In-Reply-To: <28919@nixpkgs.nixlore.dev>
References: <28919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28919/commits/b2d50bdf873197683c5a1f09eb6b225f372c89d4
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/bayespy/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/bayespy/default.nix b/pkgs/development/python-modules/bayespy/default.nix
index 07f1fa8f3578..9f99708b0714 100644
--- a/pkgs/development/python-modules/bayespy/default.nix
+++ b/pkgs/development/python-modules/bayespy/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, nose, numpy, scipy
-, matplotlib, h5py }:
+{ stdenv, buildPythonPackage, fetchPypi, pythonOlder
+, pytest, glibcLocales
+, numpy, scipy, matplotlib, h5py }:
 
 buildPythonPackage rec {
   pname = "bayespy";
@@ -15,16 +16,11 @@ buildPythonPackage rec {
     sha256 = "01cwd88ri29zy6qpvnqzljkgc44n7a17yijizr73blcnh4dz5n1w";
   };
 
-  buildInputs = [ nose ];
+  checkInputs = [ pytest glibcLocales ];
   propagatedBuildInputs = [ numpy scipy matplotlib h5py ];
 
-  # We have to move to some other directory, otherwise the tests are run on the
-  # source package, not the installed package. Also, ignore the image comparison
-  # tests as, for some reason, some of them didn't work.
   checkPhase = ''
-    mkdir temp
-    cd temp
-    nosetests --ignore-files="test_plot.py" bayespy
+    LC_ALL=en_US.utf-8 pytest -k 'not test_message_to_parents'
   '';
 
   meta = with stdenv.lib; {
