From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sympy: add antlr4 dep
Date: Thu, 12 Dec 2019 05:03:21 +0000
Message-ID: <75549.patch.a851551d3a50@nixpkgs.nixlore.dev>
In-Reply-To: <75549@nixpkgs.nixlore.dev>
References: <75549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75549/commits/a851551d3a5091661c231b44d674f82a6cbd8056
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

antlr is necessary for sympy to be able to parse latex input.
---
 pkgs/development/python-modules/sympy/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
index c09267662c17..1d30b527b2ab 100644
--- a/pkgs/development/python-modules/sympy/default.nix
+++ b/pkgs/development/python-modules/sympy/default.nix
@@ -1,9 +1,13 @@
 { lib
 , buildPythonPackage
+, isPy3k
+, isPy27
 , fetchPypi
 , fetchpatch
 , glibcLocales
 , mpmath
+, antlr4-python3-runtime
+, antlr4-python2-runtime
 }:
 
 buildPythonPackage rec {
@@ -17,7 +21,13 @@ buildPythonPackage rec {
 
   checkInputs = [ glibcLocales ];
 
-  propagatedBuildInputs = [ mpmath ];
+  propagatedBuildInputs = [
+    mpmath
+  ] ++ lib.optionals isPy3k [
+    antlr4-python3-runtime
+  ] ++ lib.optionals isPy27 [
+    antlr4-python2-runtime
+  ];
 
   # tests take ~1h
   doCheck = false;
