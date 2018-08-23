From: "Martin Geisler" <martin@geisler.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pex: 1.2.7 -> 1.4.5
Date: Thu, 23 Aug 2018 09:48:18 +0000
Message-ID: <45497.patch.eb9ee549e5d9@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497/commits/eb9ee549e5d97f607fcf0d4b9b243fd6f5552df6
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install_requires have changed from version 1.2.7 to 1.4.5 and now
also include the wheel package. So this and setuptools have been added
to propagatedBuildInputs.
---
 pkgs/development/python-modules/pex/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index b5681e61aea1..bffb262374b3 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -1,21 +1,23 @@
-{lib, buildPythonPackage, fetchPypi}:
+{lib, buildPythonPackage, fetchPypi, setuptools, wheel, pytest}:
 
 buildPythonPackage rec {
   name = "pex-${version}";
-  version = "1.2.7";
+  version = "1.4.5";
 
   src = fetchPypi {
     pname  = "pex";
-    sha256 = "1m0gx9182w1dybkyjwwjyd6i87x2dzv252ks2fj8yn6avlcp5z4q";
+    sha256 = "04s9qvx87ngfs3m91qsrmk0ll16s0ldrvlxjbg4y1ic4bgsjq3hj";
     inherit version;
   };
 
+  propagatedBuildInputs = [ setuptools wheel ];
+  checkInputs = [ pytest ];
+
   prePatch = ''
-    substituteInPlace setup.py --replace 'SETUPTOOLS_REQUIREMENT,' '"setuptools"'
+    substituteInPlace setup.py --replace 'SETUPTOOLS_REQUIREMENT,' '"setuptools",'
+    substituteInPlace setup.py --replace 'WHEEL_REQUIREMENT,' '"wheel",'
   '';
 
-  # A few more dependencies I don't want to handle right now...
-  doCheck = false;
 
   meta = {
     description = "A library and tool for generating .pex (Python EXecutable) files";
