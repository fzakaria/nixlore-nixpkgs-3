From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] pythonPackages.factory_boy: refactor remove fake_factory dependency
Date: Thu, 29 Nov 2018 14:02:03 +0000
Message-ID: <51230.patch.686be8ff0ad0@nixpkgs.nixlore.dev>
In-Reply-To: <51230@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230/commits/686be8ff0ad09c03cd1e7e20561c9f4016d48de3
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/factory_boy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/factory_boy/default.nix b/pkgs/development/python-modules/factory_boy/default.nix
index 5029870f9acb..0bb1e00778a6 100644
--- a/pkgs/development/python-modules/factory_boy/default.nix
+++ b/pkgs/development/python-modules/factory_boy/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
-, fake_factory
 , faker
 , python
 }:
@@ -15,8 +14,10 @@ buildPythonPackage rec {
     sha256 = "6f25cc4761ac109efd503f096e2ad99421b1159f01a29dbb917359dcd68e08ca";
   };
 
-  checkInputs = [ faker ];
-  propagatedBuildInputs = [ fake_factory ];
+  propagatedBuildInputs = [ faker ];
+
+  # tests not included with pypi release
+  doCheck = false;
 
   checkPhase = ''
     ${python.interpreter} -m unittest
