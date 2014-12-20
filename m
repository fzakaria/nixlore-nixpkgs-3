From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eletrum: drop python-... prefix from name
Date: Sat, 20 Dec 2014 00:07:22 +0000
Message-ID: <5406.patch.b9c096582d06@nixpkgs.nixlore.dev>
In-Reply-To: <5406@nixpkgs.nixlore.dev>
References: <5406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5406/commits/b9c096582d06e8fac5972bfd908fbd7df318de43
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index c35a2c7ff821..97ffd02e7514 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchurl, pythonPackages, slowaes, ecdsa, pyqt4 }:
+{ stdenv, fetchurl, buildPythonPackage, slowaes, ecdsa, pyqt4 }:
 
-pythonPackages.buildPythonPackage rec {
+buildPythonPackage rec {
+  namePrefix = "";
   name = "electrum-${version}";
   version = "1.9.8";
 
@@ -11,7 +12,7 @@ pythonPackages.buildPythonPackage rec {
 
   buildInputs = [ slowaes ecdsa ];
 
-  propagatedBuildInputs = [ 
+  propagatedBuildInputs = [
     slowaes
     ecdsa
     pyqt4
@@ -29,4 +30,4 @@ pythonPackages.buildPythonPackage rec {
     license = stdenv.lib.licenses.gpl3;
     maintainers = [ "emery@vfemail.net" ];
   };
-}
\ No newline at end of file
+}
