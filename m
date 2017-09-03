From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python.pkgs.secretstorage: nitpicks
Date: Sun, 03 Sep 2017 02:52:15 +0000
Message-ID: <28916.patch.1e22b70ab7a2@nixpkgs.nixlore.dev>
In-Reply-To: <28916@nixpkgs.nixlore.dev>
References: <28916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28916/commits/1e22b70ab7a218d7554ee6a62575778800ba55ad
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/secretstorage/default.nix       | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
index 5144efe16657..a4ac688c0435 100644
--- a/pkgs/development/python-modules/secretstorage/default.nix
+++ b/pkgs/development/python-modules/secretstorage/default.nix
@@ -1,25 +1,27 @@
-{ stdenv, lib, pkgs, buildPythonPackage, dbus-python, python, cryptography }:
+{ stdenv, fetchFromGitHub, buildPythonPackage
+, dbus-python, cryptography }:
 
 buildPythonPackage rec {
   pname = "secretstorage";
   version = "2.3.1";
   name = "${pname}-${version}";
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "mitya57";
     repo = "secretstorage";
-    rev = "2636a47b45aff51a21dfaf1cbd9f1f3c1347f7f4";
-    sha256 = "1xs35ywqxxriwhm79kvivad0hszcm4ah29v34vbshlqvc66qr171";
+    rev = version;
+    sha256 = "1sjd2jjbxgkkxyrfwx89x0hsnn39w2cr2qkxbg1iz52znr4sqism";
   };
 
   postPatch = "patchShebangs .";
   propagatedBuildInputs = [ dbus-python cryptography ];
-  doCheck = false;
+
+  doCheck = false; # requires dbus session
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/mitya57/secretstorage";
     description = "Python bindings to FreeDesktop.org Secret Service API";
-    license = lib.licenses.bsdOriginal;
+    license = licenses.bsdOriginal;
     platforms = platforms.linux;
   };
 }
