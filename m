From: "Jens-Rene Giesen" <me@jerengie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.slither-analyzer: fix dependencies
Date: Wed, 11 Mar 2020 21:54:58 +0000
Message-ID: <82346.patch.0ab2273e07e8@nixpkgs.nixlore.dev>
In-Reply-To: <82346@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346/commits/0ab2273e07e83a774262cfb29797f079e1971fcc
X-GitHub-Login: jerengie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package can not be build in the current state.
Adding pysha3 and the new crytic-compile package as a dependency fixes this.
---
 .../python-modules/slither-analyzer/default.nix           | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
index 0f12dbb8850c..3a2f74bf662d 100644
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ b/pkgs/development/python-modules/slither-analyzer/default.nix
@@ -2,6 +2,8 @@
 , prettytable
 , setuptools
 , solc
+, pysha3
+, crytic-compile
 }:
 
 buildPythonPackage rec {
@@ -19,7 +21,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  propagatedBuildInputs = [ prettytable setuptools ];
+  propagatedBuildInputs = [ pysha3 crytic-compile prettytable setuptools ];
 
   postFixup = ''
     wrapProgram $out/bin/slither \
@@ -33,8 +35,8 @@ buildPythonPackage rec {
       runs a suite of vulnerability detectors, prints visual information about
       contract details, and provides an API to easily write custom analyses.
     '';
-    homepage = https://github.com/trailofbits/slither;
+    homepage = "https://github.com/trailofbits/slither";
     license = licenses.agpl3;
-    maintainers = [ maintainers.asymmetric ];
+    maintainers = [ maintainers.asymmetric maintainers.jerengie ];
   };
 }
