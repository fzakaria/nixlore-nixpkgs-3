From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python.pkgs.cmd2: fix tests
Date: Mon, 19 Feb 2018 02:09:53 +0000
Message-ID: <35162.patch.7edfaee4a968@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162/commits/7edfaee4a968fc195d6557552a7c9fc2d24cd7eb
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cmd2/default.nix           | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index ed5746765722..090fbf719795 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -1,22 +1,25 @@
-{stdenv, fetchPypi, buildPythonPackage, pythonOlder
-, pyperclip, six, pyparsing
+{ stdenv, fetchPypi, buildPythonPackage, pythonOlder
+, pyperclip, six, pyparsing, vim
 , contextlib2 ? null, subprocess32 ? null
-, pytest, mock, which
+, pytest, mock, which, fetchFromGitHub, glibcLocales
 }:
 buildPythonPackage rec {
   pname = "cmd2";
   version = "0.8.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1fmpn3dwc0pyhdi6q877mb8i4vw9p9a0lgmrvsaclfah62grsfjb";
+  src = fetchFromGitHub {
+    owner = "python-cmd2";
+    repo = "cmd2";
+    rev = version;
+    sha256 = "0nw2b7n7zg51bc3glxw0l9fn91mwjnjshklhmxhyvjbsg7khf64z";
   };
 
-  # 25 out of 191 tests failed
-  doCheck=false;
-  checkInputs= [ pytest mock which ];
+  LC_ALL="en_US.UTF-8";
+
+  checkInputs= [ pytest mock which vim glibcLocales ];
   checkPhase = ''
-    py.test
+    # test_path_completion_user_expansion might be fixed in the next release
+    py.test -k 'not test_path_completion_user_expansion'
   '';
 
   propagatedBuildInputs = [
