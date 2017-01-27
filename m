From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Python: mkPythonDerivation is no longer public
Date: Fri, 27 Jan 2017 17:58:54 +0000
Message-ID: <22210.patch.1fc6ecaaae4f@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210/commits/1fc6ecaaae4fc0a9abd804865d3bc3d17fafee18
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/build-python-package.nix       | 10 ++++++++--
 pkgs/top-level/python-packages.nix                     |  5 +----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/build-python-package.nix b/pkgs/development/interpreters/python/build-python-package.nix
index 7cf061657733..3ccd751700e3 100644
--- a/pkgs/development/interpreters/python/build-python-package.nix
+++ b/pkgs/development/interpreters/python/build-python-package.nix
@@ -5,10 +5,12 @@
 
 { lib
 , python
-, mkPythonDerivation
+, wrapPython
+, unzip
+, ensureNewerSourcesHook
+, setuptools
 , bootstrapped-pip
 , flit
-, setuptools
 , wheel
 }:
 
@@ -36,4 +38,8 @@ let
     else if format == "other" then {}
     else throw "Unsupported format ${format}";
 
+    mkPythonDerivation = import ./mk-python-derivation.nix {
+      inherit lib python wrapPython unzip ensureNewerSourcesHook setuptools;
+    };
+
 in mkPythonDerivation ( attrs // formatspecific )
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98bcc7fb6a13..13663dd8c1f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25,10 +25,7 @@ let
 
   bootstrapped-pip = callPackage ../development/python-modules/bootstrapped-pip { };
 
-  mkPythonDerivation = makeOverridable( callPackage ../development/interpreters/python/mk-python-derivation.nix {
-  });
   buildPythonPackage = makeOverridable (callPackage ../development/interpreters/python/build-python-package.nix {
-    inherit mkPythonDerivation;
     inherit bootstrapped-pip;
     flit = self.flit;
   });
@@ -58,7 +55,7 @@ let
 
 in {
 
-  inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication;
+  inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k buildPythonPackage buildPythonApplication;
   inherit fetchPypi;
 
   # helpers
