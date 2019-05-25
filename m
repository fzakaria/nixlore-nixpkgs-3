From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.bjoern: fix test result checking
Date: Sat, 25 May 2019 14:01:14 +0000
Message-ID: <62055.patch.096ba17da7ca@nixpkgs.nixlore.dev>
In-Reply-To: <62055@nixpkgs.nixlore.dev>
References: <62055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62055/commits/096ba17da7ca7ff35d1fba84a548ff1c76866a9b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_wsgi_compliance.py returns a zero exit status unconditionally - to
check for a failure we need to grep the stdout. it also appears this test
is broken upstream for py27.
---
 pkgs/development/python-modules/bjoern/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bjoern/default.nix b/pkgs/development/python-modules/bjoern/default.nix
index 4a4a4a86d5ec..3b9d1e546314 100644
--- a/pkgs/development/python-modules/bjoern/default.nix
+++ b/pkgs/development/python-modules/bjoern/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, libev, python }:
+{ stdenv, buildPythonPackage, fetchPypi, libev, python, isPy3k }:
 
 buildPythonPackage rec {
   pname = "bjoern";
@@ -13,7 +13,8 @@ buildPythonPackage rec {
 
   checkPhase = ''
     ${python.interpreter} tests/keep-alive-behaviour.py 2>/dev/null
-    ${python.interpreter} tests/test_wsgi_compliance.py
+  '' + stdenv.lib.optionalString isPy3k ''
+    ${python.interpreter} tests/test_wsgi_compliance.py | (! grep -i "fail")
   '';
 
   meta = with stdenv.lib; {
