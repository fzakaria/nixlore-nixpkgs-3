From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmer: init at version 8.3 Having a FEM tool could be handy.
Date: Mon, 28 May 2018 11:14:12 +0000
Message-ID: <41171.patch.ab0432587761@nixpkgs.nixlore.dev>
In-Reply-To: <41171@nixpkgs.nixlore.dev>
References: <41171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41171/commits/ab043258776188ae8ed679e5b823ead4e2276a44
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/elmer/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/science/physics/elmer/default.nix

diff --git a/pkgs/applications/science/physics/elmer/default.nix b/pkgs/applications/science/physics/elmer/default.nix
new file mode 100644
index 000000000000..75c051472c94
--- /dev/null
+++ b/pkgs/applications/science/physics/elmer/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, cmake, gfortran, openmpi, blas, liblapack, qt4}:
+
+stdenv.mkDerivation rec {
+  name = "elmer-${version}";
+  version = "8.3";
+  src = fetchFromGitHub {
+    owner = "elmercsc";
+    repo = "elmerfem";
+    rev = "release-${version}";
+    sha256 = "0lkzalag41f3rrd0p4ym14arng4phc7x9zbhgd3qmhfbc93a7bq7";
+  };
+
+  buildInputs = [ cmake gfortran openmpi blas liblapack qt4 ];
+  configurePhase = ''
+    mkdir build
+    cd build
+    cmake -DWITH_ELMERGUI:BOOL=TRUE \
+          -DWITH_MPI:BOOL=TRUE \
+          -DCMAKE_INSTALL_PREFIX=$out ../
+  '';
+  hardeningDisable = [ "format" ];
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "An open source multiphysical simulation software";
+    longDescription = ''
+      Elmer includes physical models of fluid dynamics, structural mechanics, electromagnetics, heat transfer and acoustics, for example.
+      These are described by partial differential equations which Elmer solves by the Finite Element Method (FEM).
+    '';
+    homepage = http://www.elmerfem.org/;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.wucke13 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 972052dab5e2..d0986dc1c92b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20093,6 +20093,8 @@ with pkgs;
 
   ### PHYSICS
 
+  elmer = callPackage ../applications/science/physics/elmer { };
+
   sacrifice = callPackage ../applications/science/physics/sacrifice {};
 
   sherpa = callPackage ../applications/science/physics/sherpa {};
