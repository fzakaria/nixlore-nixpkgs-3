From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pythonPackage.backports-shutil-which: enable tests
Date: Sun, 26 Aug 2018 11:20:41 +0000
Message-ID: <45644.patch.8d4afa5f2ef0@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644/commits/8d4afa5f2ef0fbdf042069ac71479bba1104bbc8
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/backports-shutil-which/default.nix    | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/backports-shutil-which/default.nix b/pkgs/development/python-modules/backports-shutil-which/default.nix
index 69a80b530d64..9900f86567e0 100644
--- a/pkgs/development/python-modules/backports-shutil-which/default.nix
+++ b/pkgs/development/python-modules/backports-shutil-which/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchPypi, buildPythonPackage }:
+{ stdenv, fetchPypi, fetchFromGitHub, buildPythonPackage, pytest }:
 
 buildPythonPackage rec {
   pname = "backports.shutil_which";
@@ -9,8 +9,11 @@ buildPythonPackage rec {
     sha256 = "16sa3adkf71862cb9pk747pw80a2f1v5m915ijb4fgj309xrlhyx";
   };
 
-  # Tests fail: "ValueError: underlying buffer has been detached"
-  doCheck = false;
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    py.test test
+  '';
 
   meta = with stdenv.lib; {
     description = "Backport of shutil.which from Python 3.3";
