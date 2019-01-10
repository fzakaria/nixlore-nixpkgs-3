From: "leo60228" <iakornfeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pytest: disable tests on pypy Bug in tests. See https://github.com/pytest-dev/pytest/issues/3460
Date: Thu, 10 Jan 2019 19:12:55 +0000
Message-ID: <53771.patch.667fac06f5fb@nixpkgs.nixlore.dev>
In-Reply-To: <53771@nixpkgs.nixlore.dev>
References: <53771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53771/commits/667fac06f5fb37f3d2c8b52ae82cddfe75341dbf
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index dc928130cbb1..00dc9f28d4b6 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -1,6 +1,6 @@
 { stdenv, buildPythonPackage, pythonOlder, fetchPypi, attrs, hypothesis, py
 , setuptools_scm, setuptools, six, pluggy, funcsigs, isPy3k, more-itertools
-, atomicwrites, mock, writeText, pathlib2
+, atomicwrites, mock, writeText, pathlib2, isPyPy
 }:
 
 let generic = { version, sha256 }:
@@ -23,6 +23,7 @@ let generic = { version, sha256 }:
       ++ stdenv.lib.optionals (!isPy3k) [ funcsigs ]
       ++ stdenv.lib.optionals (pythonOlder "3.6") [ pathlib2 ];
 
+    doCheck = !isPyPy;
     checkPhase = ''
       runHook preCheck
       $out/bin/py.test -x testing/
