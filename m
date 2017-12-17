From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] fixup! pythonPackages.pylibgen: init at 1.3.0
Date: Sun, 17 Dec 2017 14:34:57 +0000
Message-ID: <32760.patch.5a1c2d7b9685@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/5a1c2d7b968503287fa8bf3fbacfa432fc0f56bd
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibgen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
index 252258b6c979..b6e905618024 100644
--- a/pkgs/development/python-modules/pylibgen/default.nix
+++ b/pkgs/development/python-modules/pylibgen/default.nix
@@ -1,6 +1,6 @@
-{ pythonPackages, fetchPypi , python , stdenv }:
+{ buildPythonPackage, fetchPypi , python , stdenv, requests }:
 
-pythonPackages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "pylibgen";
   version = "1.3.0";
   name = "${pname}-${version}";
@@ -10,7 +10,7 @@ pythonPackages.buildPythonPackage rec {
     sha256 = "16hj4x1j490w0wnrqv1la0jlbywiv3fx7ps62i008djbampc9li9";
   };
 
-  propagatedBuildInputs = with pythonPackages; [
+  propagatedBuildInputs = [
     requests
   ];
 
