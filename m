From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.testpath: build from src instead of pre-built binary
Date: Sat, 09 Feb 2019 19:53:23 +0000
Message-ID: <55492.patch.850e93ef0219@nixpkgs.nixlore.dev>
In-Reply-To: <55492@nixpkgs.nixlore.dev>
References: <55492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55492/commits/850e93ef0219a45bb101345cf1b3b8bbd6255a9e
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In older releases of testpath, pypi only had a pre-compiled binary wheel;
however, newer releases have a tar.gz src file that we can use to build and test
this ourselves.
---
 pkgs/development/python-modules/testpath/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
index 8bdd50f52d25..32d95b916bfa 100644
--- a/pkgs/development/python-modules/testpath/default.nix
+++ b/pkgs/development/python-modules/testpath/default.nix
@@ -1,18 +1,22 @@
 { stdenv
+, lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
+, pathlib2
 }:
 
 buildPythonPackage rec {
   pname = "testpath";
   version = "0.4.2";
-  format = "wheel";
 
   src = fetchPypi {
-    inherit pname version format;
-    sha256 = "46c89ebb683f473ffe2aab0ed9f12581d4d078308a3cb3765d79c6b2317b0109";
+    inherit pname version;
+    sha256 = "b694b3d9288dbd81685c5d2e7140b81365d46c29f5db4bc659de5aa6b98780f8";
   };
 
+  propagatedBuildInputs = lib.optional (pythonOlder "3.4") pathlib2;
+
   meta = with stdenv.lib; {
     description = "Test utilities for code working with files and commands";
     license = licenses.mit;
