From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] pythonPackages.petsc4py: Fix build inputs and add missing comment
Date: Wed, 06 Feb 2019 19:27:04 +0000
Message-ID: <55358.patch.8b2a673354a1@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358/commits/8b2a673354a14b09c0ff8d36adb985b7e6000b7f
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove mpi4py and make other packages nativeBuildInputs,
except numpy, which is propagated.
---
 .../python-modules/petsc4py/default.nix       | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/petsc4py/default.nix b/pkgs/development/python-modules/petsc4py/default.nix
index 4d6c33d38404..3d6c4f0a4dd6 100644
--- a/pkgs/development/python-modules/petsc4py/default.nix
+++ b/pkgs/development/python-modules/petsc4py/default.nix
@@ -4,10 +4,9 @@
 , buildPythonPackage
 , cython
 , numpy
-, petsc
 , openmpi
 , openssh
-, mpi4py
+, petsc
 , pytest }:
 
 buildPythonPackage rec {
@@ -21,20 +20,14 @@ buildPythonPackage rec {
 
   PETSC_DIR = "${petsc}";
 
+  # The "build_src --force" flag is used to re-build the package's cython code.
+  # This prevents issues when using multiple cython-based packages
+  # together (for example, mpi4py and petsc4py) due to code that has been
+  # generated with incompatible cython versions.
   setupPyBuildFlags = [ "build_src --force" ];
 
-  buildInputs = [
-    cython
-    numpy
-    openssh
-    mpi4py
-  ];
-
-  propagatedBuildInputs = [
-    petsc
-    openmpi
-  ];
-
+  nativeBuildInputs = [ cython openmpi openssh ];
+  propagatedBuildInputs = [ numpy ];
   checkInputs = [ pytest ];
 
   meta = {
