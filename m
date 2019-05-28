From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.cmd2_8: 0.8.0 -> 0.8.9, fix build
Date: Tue, 28 May 2019 20:02:12 +0000
Message-ID: <62171.patch.edd7fb36cef2@nixpkgs.nixlore.dev>
In-Reply-To: <62171@nixpkgs.nixlore.dev>
References: <62171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62171/commits/edd7fb36cef2319c1b717561a68ea9a01f963a13
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmd2/old.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cmd2/old.nix b/pkgs/development/python-modules/cmd2/old.nix
index 8f75170c58c4..897db6c727d2 100644
--- a/pkgs/development/python-modules/cmd2/old.nix
+++ b/pkgs/development/python-modules/cmd2/old.nix
@@ -2,17 +2,17 @@
 , pyperclip, six, pyparsing, vim
 , contextlib2 ? null, subprocess32 ? null
 , pytest, mock, which, fetchFromGitHub, glibcLocales
-, runtimeShell
+, runtimeShell, wcwidth, enum34
 }:
 buildPythonPackage rec {
   pname = "cmd2";
-  version = "0.8.0";
+  version = "0.8.9";
 
   src = fetchFromGitHub {
     owner = "python-cmd2";
     repo = "cmd2";
     rev = version;
-    sha256 = "0nw2b7n7zg51bc3glxw0l9fn91mwjnjshklhmxhyvjbsg7khf64z";
+    sha256 = "1zil4z4qgvs8pxmz09g4352mxxir5j17k86r1qmwwv7fv93a80f9";
   };
 
   LC_ALL="en_US.UTF-8";
@@ -27,16 +27,15 @@ buildPythonPackage rec {
   '';
 
   checkInputs= [ pytest mock which vim glibcLocales ];
-  checkPhase = ''
-    # test_path_completion_user_expansion might be fixed in the next release
-    py.test -k 'not test_path_completion_user_expansion'
-  '';
+  checkPhase = "py.test";
   doCheck = !stdenv.isDarwin;
 
   propagatedBuildInputs = [
     pyperclip
     six
     pyparsing
+    wcwidth
+    enum34
   ]
   ++ stdenv.lib.optional (pythonOlder "3.5") contextlib2
   ++ stdenv.lib.optional (pythonOlder "3.0") subprocess32
