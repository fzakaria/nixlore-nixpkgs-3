From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pcsclite: refactor
Date: Thu, 19 Jan 2017 14:24:32 +0000
Message-ID: <21991.patch.e735f85c4d9b@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991/commits/e735f85c4d9b359ec5c84f5fb366980b6ccee0cb
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscard/default.nix        | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
index b1f991b1adc5..bb2291fb4ac3 100644
--- a/pkgs/development/python-modules/pyscard/default.nix
+++ b/pkgs/development/python-modules/pyscard/default.nix
@@ -1,27 +1,28 @@
-{ stdenv, fetchurl, fetchpatch, python, buildPythonPackage, swig, pcsclite }:
+{ stdenv, fetchurl, buildPythonPackage, swig, pcsclite }:
 
 buildPythonPackage rec {
-  name = "pyscard-1.9.4";
-  namePrefix = "";
+  name = "pyscard-${version}";
+  version = "1.9.4";
 
   src = fetchurl {
     url = "mirror://pypi/p/pyscard/${name}.tar.gz";
     sha256 = "0gn0p4p8dhk99g8vald0dcnh45jbf82bj72n4djyr8b4hawkck4v";
   };
 
-  configurePhase = "";
+  patchPhase = ''
+    sed -e 's!"libpcsclite\.so\.1"!"${pcsclite}/lib/libpcsclite.so.1"!' \
+        -i smartcard/scard/winscarddll.c
+  '';
 
+  NIX_CFLAGS_COMPILE = "-isystem ${pcsclite}/include/PCSC/";
 
-  LDFLAGS="-L${pcsclite}/lib";
-  CFLAGS="-I${pcsclite}/include/PCSC";
-
-  propagatedBuildInputs = [ swig pcsclite ];
-
-  #doCheck = !(python.isPypy or stdenv.isDarwin); # error: AF_UNIX path too long
+  propagatedBuildInputs = [ pcsclite ];
+  buildInputs = [ swig ];
 
   meta = {
     homepage = "https://pyscard.sourceforge.io/";
     description = "Smartcard library for python";
     license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ layus ];
   };
 }
