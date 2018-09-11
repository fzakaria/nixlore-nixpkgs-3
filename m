From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/37] pythonPackages.pathlib2: refactor add testing all pass
Date: Tue, 11 Sep 2018 17:07:19 +0000
Message-ID: <46531.patch.23d979e1333a@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/23d979e1333adf8971bc42f4d0b83a27c54219a3
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pathlib2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pathlib2/default.nix b/pkgs/development/python-modules/pathlib2/default.nix
index 412186e6075b..d0937b1d03d8 100644
--- a/pkgs/development/python-modules/pathlib2/default.nix
+++ b/pkgs/development/python-modules/pathlib2/default.nix
@@ -1,11 +1,13 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, python
 , six
 , pythonOlder
 , scandir
 , glibcLocales
 , mock
+, nose
 }:
 
 if !(pythonOlder "3.4") then null else buildPythonPackage rec {
@@ -24,6 +26,10 @@ if !(pythonOlder "3.4") then null else buildPythonPackage rec {
     export LC_ALL="en_US.UTF-8"
   '';
 
+  checkPhase = ''
+    ${python.interpreter} tests/test_pathlib2.py
+  '';
+
   meta = {
     description = "This module offers classes representing filesystem paths with semantics appropriate for different operating systems.";
     homepage = https://pypi.python.org/pypi/pathlib2/;
