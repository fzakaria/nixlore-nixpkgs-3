From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.subunit: enable tests
Date: Thu, 30 Jan 2020 16:22:46 +0000
Message-ID: <78877.patch.c39e4cb61826@nixpkgs.nixlore.dev>
In-Reply-To: <78877@nixpkgs.nixlore.dev>
References: <78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78877/commits/c39e4cb618267fa676314bc0b70f059245da7789
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable & run tests built into the subunit package.
---
 pkgs/development/python-modules/subunit/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index eeef94e6c765..3c159412fd79 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -1,5 +1,6 @@
 { buildPythonPackage
 , pkgs
+, python
 , testtools
 , testscenarios
 }:
@@ -9,7 +10,6 @@ buildPythonPackage {
   src = pkgs.subunit.src;
 
   propagatedBuildInputs = [ testtools ];
-  checkInputs = [ testscenarios ];
   nativeBuildInputs = [ pkgs.pkgconfig ];
   buildInputs = [ pkgs.check pkgs.cppunit ];
 
@@ -17,6 +17,12 @@ buildPythonPackage {
     sed -i 's/version=VERSION/version="${pkgs.subunit.version}"/' setup.py
   '';
 
+  checkInputs = [ python testscenarios ];
+  pythonImportsCheck = [ "subunit" ];
+  checkPhase = ''
+    ${python.interpreter} all_tests.py
+  '';
+
   meta = pkgs.subunit.meta;
 
 }
