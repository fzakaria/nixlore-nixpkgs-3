From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] pythonPackages.konfig: fix tests
Date: Sun, 08 Apr 2018 01:04:46 +0000
Message-ID: <38586.patch.e5fe06ee63d6@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/e5fe06ee63d615add97a3409e62b870cdae13dbb
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0862ca375c97d30aba8bb724f4f4358eba73de68)
---
 .../python-modules/konfig/default.nix           | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/konfig/default.nix b/pkgs/development/python-modules/konfig/default.nix
index aba97c7204e3..e7062bad5ee7 100644
--- a/pkgs/development/python-modules/konfig/default.nix
+++ b/pkgs/development/python-modules/konfig/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k, writeText, configparser, six }:
+{ lib, buildPythonPackage, fetchFromGitHub, isPy3k, writeText, configparser, six, pytest, glibcLocales }:
 
 buildPythonPackage rec {
   pname = "konfig";
@@ -8,9 +8,12 @@ buildPythonPackage rec {
   # the standard library in python 3.2 or above.
   disabled = isPy3k;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "7aa4c6463d6c13f4c98c02a998cbef4729da9ad69b676627acc8d3b3efb02b57";
+  # PyPI tarball is missing utf8.ini, required for tests
+  src = fetchFromGitHub {
+    owner = "mozilla-services";
+    repo = pname;
+    rev = version;
+    sha256 = "1h780fbrv275dcik4cs3rincza805z6q726b48r4a0qmh5d8160c";
   };
 
   propagatedBuildInputs = [ configparser six ];
@@ -31,6 +34,12 @@ buildPythonPackage rec {
            classifiers=classifiers,
   '') ];
 
+  checkInputs = [ pytest glibcLocales ];
+
+  checkPhase = ''
+    LC_ALL=en_US.utf8 pytest -v konfig/tests
+  '';
+
   meta = with lib; {
     description = "Yet Another Config Parser";
     homepage    = "https://github.com/mozilla-services/konfig";
