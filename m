From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pomegranate: now fetching from PyPi
Date: Wed, 13 Sep 2017 23:10:45 +0000
Message-ID: <29338.patch.58af526c962a@nixpkgs.nixlore.dev>
In-Reply-To: <29338@nixpkgs.nixlore.dev>
References: <29338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29338/commits/58af526c962a7e43649675046eafbb7f0de1d03f
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pomegranate/default.nix       | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index ba9340863278..94c3295f029c 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -1,20 +1,18 @@
-{ stdenv, pythonPackages, fetchFromGitHub }:
+{ stdenv, buildPythonPackage, fetchPypi, numpy, scipy, cython, networkx, joblib, nose }:
 
-pythonPackages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "pomegranate";
   version = "0.7.7";
   name  = "${pname}-${version}";
 
-  src = fetchFromGitHub {
-    repo = "pomegranate";
-    owner = "jmschrei";
-    rev = version;
-    sha256 = "07zkg9jxjql00ppmkc4wsm2xidx58xnkmbbqaqv8jmh67y80yx75";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b5b7a6256778fc4097ee77caec28ec845ec1fee3d701f3f26f83860b2d45c453";
   };
 
-  propagatedBuildInputs = with pythonPackages; [ numpy scipy cython networkx joblib ];
+  propagatedBuildInputs = [ numpy scipy cython networkx joblib ];
 
-  buildInputs = [ pythonPackages.nose ];
+  checkInputs = [ nose ];
 
   meta = with stdenv.lib; {
     description = "Probabilistic and graphical models for Python, implemented in cython for speed";
