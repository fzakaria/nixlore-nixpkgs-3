From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.root_numpy: add setuptools dependency
Date: Sat, 14 Dec 2019 07:24:36 +0000
Message-ID: <75641.patch.70246d928069@nixpkgs.nixlore.dev>
In-Reply-To: <75641@nixpkgs.nixlore.dev>
References: <75641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75641/commits/70246d928069bf6e4172d40c714201627a9ed16b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/root_numpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/root_numpy/default.nix b/pkgs/development/python-modules/root_numpy/default.nix
index dc2c5f790b59..910a37ddd576 100644
--- a/pkgs/development/python-modules/root_numpy/default.nix
+++ b/pkgs/development/python-modules/root_numpy/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchPypi, isPy3k, buildPythonPackage, numpy, root, nose }:
+{ lib, fetchPypi, isPy3k, buildPythonPackage, numpy, root, nose, setuptools }:
 
 buildPythonPackage rec {
   pname = "root_numpy";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     nosetests -s -v root_numpy
   '';
 
-  propagatedBuildInputs = [ numpy root ];
+  propagatedBuildInputs = [ numpy root setuptools ];
 
   meta = with lib; {
     homepage = http://scikit-hep.org/root_numpy;
