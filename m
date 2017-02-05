From: "David Terry" <davidterry@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ycmd: 2016-01-12 -> 2017-02-03
Date: Sun, 05 Feb 2017 12:11:02 +0000
Message-ID: <22463.patch.f0421b3f1c8c@nixpkgs.nixlore.dev>
In-Reply-To: <22463@nixpkgs.nixlore.dev>
References: <22463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22463/commits/f0421b3f1c8cab5d4790d7c9500655a49fa91b04
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ycmd/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/misc/ycmd/default.nix b/pkgs/development/tools/misc/ycmd/default.nix
index 57b4fe99b2f8..00679c6a0558 100644
--- a/pkgs/development/tools/misc/ycmd/default.nix
+++ b/pkgs/development/tools/misc/ycmd/default.nix
@@ -1,22 +1,18 @@
-{ stdenv, fetchgit, cmake, llvmPackages, boost, python2Packages
-}:
+{ stdenv, fetchgit, cmake, llvmPackages, boost, python, python2Packages }:
 
-let
-  inherit (python2Packages) python mkPythonDerivation waitress frozendict bottle;
-in mkPythonDerivation rec {
-  name = "ycmd-2016-01-12";
+python2Packages.mkPythonDerivation rec {
+  name = "ycmd-${version}";
+  version = "2017-02-03";
   namePrefix = "";
 
   src = fetchgit {
     url = "git://github.com/Valloric/ycmd.git";
-    rev = "f982f6251c5ff85e3abe6e862aad8bcd19e85ece";
-    sha256 = "1g0hivv3wla7z5dgnkcn3ny38p089pjfj36nx6k29zmprgmjinyr";
+    rev = "ec7a154f8fe50c071ecd0ac6841de8a50ce92f5d";
+    sha256 = "0rzxgqqqmmrv9r4k2ji074iprhw6sb0jkvh84wvi45yfyphsh0xi";
   };
 
   buildInputs = [ cmake boost ];
 
-  propagatedBuildInputs = [ waitress frozendict bottle ];
-
   buildPhase = ''
     export EXTRA_CMAKE_ARGS=-DPATH_TO_LLVM_ROOT=${llvmPackages.clang-unwrapped}
     ${python.interpreter} build.py --clang-completer --system-boost
@@ -26,7 +22,7 @@ in mkPythonDerivation rec {
 
   installPhase = ''
     mkdir -p $out/lib/ycmd/third_party $out/bin
-    cp -r ycmd/ CORE_VERSION libclang.so.* ycm_client_support.so ycm_core.so $out/lib/ycmd/
+    cp -r ycmd/ third_party/ CORE_VERSION libclang.so.* ycm_core.so $out/lib/ycmd/
     ln -s $out/lib/ycmd/ycmd/__main__.py $out/bin/ycmd
   '';
 
