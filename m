From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] pythonPackages.geopy: enable the packge on Python3
Date: Wed, 17 Jul 2019 01:39:40 +0000
Message-ID: <64962.patch.6f40b1c93eb2@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962/commits/6f40b1c93eb2fba0133085bbab9ecdc9f72d2be7
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geopy/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
index 9dbfeb7472c0..fa75ab9de75e 100644
--- a/pkgs/development/python-modules/geopy/default.nix
+++ b/pkgs/development/python-modules/geopy/default.nix
@@ -1,30 +1,28 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, geographiclib
 , isPy27
 , mock
-, tox
 , pylint
+, pythonOlder
+, tox
 }:
 
 buildPythonPackage rec {
   pname = "geopy";
   version = "1.20.0";
-  disabled = !isPy27;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "9419bc90ee6231590c4ae7acf1cf126cefbd0736942da7a6a1436946e80830e2";
   };
 
-  doCheck = false;  # too much
-
-  buildInputs = [ mock tox pylint ];
+  propagatedBuildInputs = [ geographiclib ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/geopy/geopy";
     description = "Python Geocoding Toolbox";
     license = licenses.mit;
   };
-
 }
