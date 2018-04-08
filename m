From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] pythonPackages.konfig: move expression
Date: Sun, 08 Apr 2018 01:04:45 +0000
Message-ID: <38586.patch.c45899ec14d7@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/c45899ec14d77b74f7d693b19da2ca5e063d96fb
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7a6483309c5ba08a6fccbfe1d211f98a9061b24)
---
 .../python-modules/konfig/default.nix           | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/konfig/default.nix b/pkgs/development/python-modules/konfig/default.nix
index e7062bad5ee7..aba97c7204e3 100644
--- a/pkgs/development/python-modules/konfig/default.nix
+++ b/pkgs/development/python-modules/konfig/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, isPy3k, writeText, configparser, six, pytest, glibcLocales }:
+{ lib, buildPythonPackage, fetchPypi, isPy3k, writeText, configparser, six }:
 
 buildPythonPackage rec {
   pname = "konfig";
@@ -8,12 +8,9 @@ buildPythonPackage rec {
   # the standard library in python 3.2 or above.
   disabled = isPy3k;
 
-  # PyPI tarball is missing utf8.ini, required for tests
-  src = fetchFromGitHub {
-    owner = "mozilla-services";
-    repo = pname;
-    rev = version;
-    sha256 = "1h780fbrv275dcik4cs3rincza805z6q726b48r4a0qmh5d8160c";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7aa4c6463d6c13f4c98c02a998cbef4729da9ad69b676627acc8d3b3efb02b57";
   };
 
   propagatedBuildInputs = [ configparser six ];
@@ -34,12 +31,6 @@ buildPythonPackage rec {
            classifiers=classifiers,
   '') ];
 
-  checkInputs = [ pytest glibcLocales ];
-
-  checkPhase = ''
-    LC_ALL=en_US.utf8 pytest -v konfig/tests
-  '';
-
   meta = with lib; {
     description = "Yet Another Config Parser";
     homepage    = "https://github.com/mozilla-services/konfig";
