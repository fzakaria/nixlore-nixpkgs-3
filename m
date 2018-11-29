From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pythonPackages.factory_boy: 2.6.1 -> 2.11.1
Date: Thu, 29 Nov 2018 14:02:00 +0000
Message-ID: <51230.patch.d79b035c5d43@nixpkgs.nixlore.dev>
In-Reply-To: <51230@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230/commits/d79b035c5d43c07312d3d4f748e69af37c1975eb
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/factory_boy/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/factory_boy/default.nix b/pkgs/development/python-modules/factory_boy/default.nix
index 1a491f2c8f0d..5029870f9acb 100644
--- a/pkgs/development/python-modules/factory_boy/default.nix
+++ b/pkgs/development/python-modules/factory_boy/default.nix
@@ -2,6 +2,8 @@
 , buildPythonPackage
 , fetchPypi
 , fake_factory
+, faker
+, python
 }:
 
 buildPythonPackage rec {
@@ -13,8 +15,13 @@ buildPythonPackage rec {
     sha256 = "6f25cc4761ac109efd503f096e2ad99421b1159f01a29dbb917359dcd68e08ca";
   };
 
+  checkInputs = [ faker ];
   propagatedBuildInputs = [ fake_factory ];
 
+  checkPhase = ''
+    ${python.interpreter} -m unittest
+  '';
+
   meta = with stdenv.lib; {
     description = "A Python package to create factories for complex objects";
     homepage    = https://github.com/rbarrois/factory_boy;
