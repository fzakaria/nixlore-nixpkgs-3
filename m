From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest: 5.2.2 -> 5.3.0
Date: Tue, 05 Nov 2019 10:01:24 +0000
Message-ID: <72825.patch.a88fd09306cd@nixpkgs.nixlore.dev>
In-Reply-To: <72825@nixpkgs.nixlore.dev>
References: <72825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72825/commits/a88fd09306cd478d9a8d8ab0674d288f0b488dd4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index 39eed4f13c60..ece0db7b7c9d 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -2,8 +2,9 @@
 , setuptools_scm, setuptools, six, pluggy, funcsigs, isPy3k, more-itertools
 , atomicwrites, mock, writeText, pathlib2, wcwidth, packaging, isPyPy, python
 }:
+
 buildPythonPackage rec {
-  version = "5.2.2";
+  version = "5.3.0";
   pname = "pytest";
 
   disabled = !isPy3k;
@@ -15,7 +16,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "27abc3fef618a01bebb1f0d6d303d2816a99aa87a5968ebc32fe971be91eb1e6";
+    sha256 = "1sq1q97lf56zivb6n1kpwwpdli94px0qnw3dw01bxn55c17xg5qq";
   };
 
   checkInputs = [ hypothesis mock ];
