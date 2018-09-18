From: "Yury G. Kudryashov" <urkud@urkud.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python.pkgs.hypothesis: 3.66.2 -> 3.69.2
Date: Tue, 18 Sep 2018 23:36:36 +0000
Message-ID: <46875.patch.6b6f4c2836a3@nixpkgs.nixlore.dev>
In-Reply-To: <46875@nixpkgs.nixlore.dev>
References: <46875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46875/commits/6b6f4c2836a327d8ba70014faa72dbaa97b10863
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also set checkPhase only if doCheck is true (may be, this trick should
be moved to the buildPythonPackage function).
---
 .../python-modules/hypothesis/default.nix     | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 5694ea92405c..f0b5e32992f2 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -2,14 +2,15 @@
 , isPy3k, attrs, coverage, enum34
 , doCheck ? true, pytest, pytest_xdist, flaky, mock
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (rec {
   # http://hypothesis.readthedocs.org/en/latest/packaging.html
 
   # Hypothesis has optional dependencies on the following libraries
   # pytz fake_factory django numpy pytest
   # If you need these, you can just add them to your environment.
 
-  version = "3.66.2";
+  version = "3.69.2";
   pname = "hypothesis";
 
   # Use github tarballs that includes tests
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     owner = "HypothesisWorks";
     repo = "hypothesis-python";
     rev = "hypothesis-python-${version}";
-    sha256 = "17ywbwa76z7f0pgash0003fvm25fsj7hxdrdiprdbv99y3i8bm88";
+    sha256 = "08pg05s7866sd32d48n9m4rkl5h758dv2qjjkz1yjhn6djqpisnl";
   };
 
   postUnpack = "sourceRoot=$sourceRoot/hypothesis-python";
@@ -27,14 +28,17 @@ buildPythonPackage rec {
   checkInputs = [ pytest pytest_xdist flaky mock ];
   inherit doCheck;
 
-  checkPhase = ''
-    rm tox.ini # This file changes how py.test runs and breaks it
-    py.test tests/cover
-  '';
-
   meta = with lib; {
     description = "A Python library for property based testing";
     homepage = https://github.com/HypothesisWorks/hypothesis;
     license = licenses.mpl20;
   };
 }
+//
+# We use this trick to avoid rebuilding py.test, if only checkPhase was changed.
+(if doCheck then {
+  checkPhase = ''
+    rm tox.ini # This file changes how py.test runs and breaks it
+    py.test tests/cover
+  '';
+} else {}))
