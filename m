From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nibabel: unbreak tests/package
Date: Fri, 10 Jan 2020 21:37:54 +0000
Message-ID: <77472.patch.26183becb39f@nixpkgs.nixlore.dev>
In-Reply-To: <77472@nixpkgs.nixlore.dev>
References: <77472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77472/commits/26183becb39fbf450f967ef4c21391e1fab9bfb5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibabel/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index 979f12c8d985..d4da8d1f9853 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchPypi
 , isPy3k
@@ -7,6 +8,7 @@
 , mock
 , nose
 , numpy
+, pytest
 , six
 }:
 
@@ -25,16 +27,18 @@ buildPythonPackage rec {
     six
   ] ++ lib.optional (!isPy3k) bz2file;
 
-  checkInputs = [ nose mock ];
+  checkInputs = [ nose mock pytest ];
 
   checkPhase = ''
-    nosetests
+    nosetests -e "test_fallback_version"
   '';
+  # `test_fallback_version` temporarily disabled due to https://github.com/nipy/nibabel/issues/855
 
   meta = with lib; {
     homepage = https://nipy.org/nibabel/;
     description = "Access a multitude of neuroimaging data formats";
     license = licenses.mit;
     maintainers = with maintainers; [ ashgillman ];
+    platforms = platforms.x86_64;  # some tests fail for unclear reasons on aarch64
   };
 }
