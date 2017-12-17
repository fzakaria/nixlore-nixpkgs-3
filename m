From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] fixup! pythonPackages.pylibgen: init at 1.3.0
Date: Sun, 17 Dec 2017 14:34:52 +0000
Message-ID: <32760.patch.415553386d33@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/415553386d33d8786cc6db403b4f92e6902566fb
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibgen/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
index 30aec3615a13..0d236c6e7a06 100644
--- a/pkgs/development/python-modules/pylibgen/default.nix
+++ b/pkgs/development/python-modules/pylibgen/default.nix
@@ -1,6 +1,6 @@
-{ python3Packages, fetchPypi , python , stdenv }:
+{ pythonPackages, fetchPypi , python , stdenv }:
 
-python3Packages.buildPythonPackage rec {
+pythonPackages.buildPythonPackage rec {
   pname = "pylibgen";
   version = "1.3.0";
   name = "${pname}-${version}";
@@ -10,7 +10,7 @@ python3Packages.buildPythonPackage rec {
     sha256 = "16hj4x1j490w0wnrqv1la0jlbywiv3fx7ps62i008djbampc9li9";
   };
 
-  buildInputs = with python3Packages; [
+  buildInputs = with pythonPackages; [
     requests
   ];
 
@@ -19,7 +19,6 @@ python3Packages.buildPythonPackage rec {
     description = "Programmatic Python interface for Library Genesis";
     license     = stdenv.lib.licenses.mit;
     maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
-    platforms   = stdenv.lib.platforms.unix;
   };
 }
 
