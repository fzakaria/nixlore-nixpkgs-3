From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.curtsies: fix build
Date: Fri, 23 Feb 2018 13:39:58 +0000
Message-ID: <35394.patch.d62ac03ba01b@nixpkgs.nixlore.dev>
In-Reply-To: <35394@nixpkgs.nixlore.dev>
References: <35394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35394/commits/d62ac03ba01bf0a7923d18bcde131b6a760c7bd0
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/curtsies/default.nix          | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
index 8d6052c5299f..d3c2f37c5d25 100644
--- a/pkgs/development/python-modules/curtsies/default.nix
+++ b/pkgs/development/python-modules/curtsies/default.nix
@@ -1,25 +1,27 @@
-{ stdenv, buildPythonPackage, fetchPypi, blessings, mock, nose, pyte, pytest, wcwidth }:
+{ stdenv, buildPythonPackage, fetchPypi
+, blessings, mock, nose, pyte, pytest
+, wcwidth, typing
+}:
 
 buildPythonPackage rec {
   pname = "curtsies";
   version = "0.3.0";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "89c802ec051d01dec6fc983e9856a3706e4ea8265d2940b1f6d504a9e26ed3a9";
   };
 
-  propagatedBuildInputs = [ blessings wcwidth pyte ];
+  propagatedBuildInputs = [ blessings wcwidth pyte typing ];
 
   checkInputs = [ nose mock pytest ];
 
-  checkPhase = ''
-    py.test
-  '';
+  checkPhase = "py.test";
 
   meta = with stdenv.lib; {
     description = "Curses-like terminal wrapper, with colored strings!";
-    homepage = https://pypi.python.org/pypi/curtsies;
-    license = licenses.mit;
+    homepage    = https://pypi.python.org/pypi/curtsies;
+    license     = licenses.mit;
     maintainers = with maintainers; [ flokli ];
   };
 }
