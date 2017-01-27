From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Python: bootstrapped-pip rewrite
Date: Fri, 27 Jan 2017 17:58:52 +0000
Message-ID: <22210.patch.b43a5096b0d1@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210/commits/b43a5096b0d116b037fec90f419f56142007ce25
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bootstrapped-pip/default.nix              | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index 8b6b80320819..896956373167 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -1,11 +1,22 @@
-{ stdenv, python, fetchurl, makeWrapper, unzip }:
+{ stdenv, python, fetchPypi, makeWrapper, unzip, buildPythonPackage }:
 
-stdenv.mkDerivation rec {
-  name = "${python.libPrefix}-bootstrapped-pip-${version}";
+let
   version = "9.0.1";
-
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/b6/ac/7015eb97dc749283ffdec1c3a88ddb8ae03b8fad0f0e611408f196358da3/pip-9.0.1-py2.py3-none-any.whl";
+  # Hash of the wheel
+  sha256 = "690b762c0a8460c303c089d5d0be034fb15a5ea2b75bdf565f40421f542fefb0";
+in buildPythonPackage rec {
+  pname = "bootstrapped-pip";
+  inherit version;
+  name = "${pname}-${version}";
+  format = "other";         # For bootstrapping
+  catchConflicts = false;   # For bootstrapping
+
+  # We download a wheel, but, because we cannot use `format = "wheel";` yet at this point
+  # we manually install the wheel.
+  src = fetchPypi {
+    inherit version;
+    pname = "pip";
+    format = "wheel";
     sha256 = "690b762c0a8460c303c089d5d0be034fb15a5ea2b75bdf565f40421f542fefb0";
   };
 
@@ -14,15 +25,10 @@ stdenv.mkDerivation rec {
     unzip -d $out/${python.sitePackages} $src
   '';
 
-
-  patchPhase = ''
-    mkdir -p $out/bin
-  '';
-
   buildInputs = [ python makeWrapper unzip ];
 
   installPhase = ''
-
+    mkdir -p $out/bin
     # install pip binary
     echo '#!${python.interpreter}' > $out/bin/pip
     echo 'import sys;from pip import main' >> $out/bin/pip
