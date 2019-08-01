From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyproj: 2.2.1 -> 2.2.2
Date: Thu, 01 Aug 2019 18:31:27 +0000
Message-ID: <65740.patch.761b8a9f2c5c@nixpkgs.nixlore.dev>
In-Reply-To: <65740@nixpkgs.nixlore.dev>
References: <65740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65740/commits/761b8a9f2c5c59adce6426cfdf87fbd87751ff0b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyproj/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index ddfecbe8ec51..0f2763faf609 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, python, pkgs, pythonOlder, substituteAll
+{ lib, buildPythonPackage, fetchFromGitHub, python, pkgs, pythonOlder, substituteAll
 , aenum
 , cython
 , pytest
@@ -8,11 +8,13 @@
 
 buildPythonPackage rec {
   pname = "pyproj";
-  version = "2.2.1";
+  version = "2.2.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0yigcxwmx5cczipf2mpmy2gq1dnl0635yjvjq86ay47j1j5fd2gc";
+  src = fetchFromGitHub {
+    owner = "pyproj4";
+    repo = "pyproj";
+    rev = "v${version}rel";
+    sha256 = "0mb0jczgqh3sma69k7237i38h09gxgmvmddls9hpw4f3131f5ax7";
   };
 
   # force pyproj to use ${pkgs.proj}
