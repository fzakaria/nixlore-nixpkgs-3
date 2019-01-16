From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.pyowm: disable python2
Date: Wed, 16 Jan 2019 21:50:53 +0000
Message-ID: <54108.patch.237996641d27@nixpkgs.nixlore.dev>
In-Reply-To: <54108@nixpkgs.nixlore.dev>
References: <54108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54108/commits/237996641d2705fbd5552bfac628754d26f7c5d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer supported upstream.
---
 pkgs/development/python-modules/pyowm/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyowm/default.nix b/pkgs/development/python-modules/pyowm/default.nix
index f0f9438087e0..a31f547af3d6 100644
--- a/pkgs/development/python-modules/pyowm/default.nix
+++ b/pkgs/development/python-modules/pyowm/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, requests, geojson }:
+{ lib, buildPythonPackage, fetchPypi, requests, geojson, isPy27 }:
 
 buildPythonPackage rec {
   pname = "pyowm";
@@ -9,14 +9,9 @@ buildPythonPackage rec {
     sha256 = "1xvcv3sbcn9na8cwz21nnjlixysfk5lymnf65d1nqkbgacc1mm4g";
   };
 
-  propagatedBuildInputs = [ requests geojson ];
+  disabled = isPy27;
 
-  # This may actually break the package.
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "requests>=2.18.2,<2.19" "requests"  \
-      --replace "geojson>=2.3.0,<2.4" "geojson<2.5,>=2.3.0"
-  '';
+  propagatedBuildInputs = [ requests geojson ];
 
   # No tests in archive
   doCheck = false;
