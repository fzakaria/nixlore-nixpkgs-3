From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kerbrute: migrate to pyproject, modernize
Date: Fri, 01 Jan 2027 23:08:04 +0000
Message-ID: <610348.patch.f3b11f6441c7@nixpkgs.nixlore.dev>
In-Reply-To: <610348@nixpkgs.nixlore.dev>
References: <610348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610348/commits/f3b11f6441c7c1d46061bb1660707da7b876eefc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kerbrute/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/kerbrute/package.nix b/pkgs/by-name/ke/kerbrute/package.nix
index 9eaecfbbf20e..06c719321531 100644
--- a/pkgs/by-name/ke/kerbrute/package.nix
+++ b/pkgs/by-name/ke/kerbrute/package.nix
@@ -1,26 +1,30 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kerbrute";
   version = "0.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-ok/yttRSkCaEdV4aM2670qERjgDBll6Oi3L5TV5YEEA=";
   };
 
-  # This package does not have any tests
-  doCheck = false;
+  build-system = with python3Packages; [ setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     impacket
   ];
 
+  # This package does not have any tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "kerbrute" ];
+
   installCheckPhase = ''
     $out/bin/kerbrute --version
   '';
