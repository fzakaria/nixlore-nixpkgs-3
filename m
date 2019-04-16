From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hypre: init at 2.15.1
Date: Tue, 16 Apr 2019 13:22:12 +0000
Message-ID: <59714.patch.415fbb36d913@nixpkgs.nixlore.dev>
In-Reply-To: <59714@nixpkgs.nixlore.dev>
References: <59714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59714/commits/415fbb36d91337334be0507297bcfb3d2e9f09b8
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/hypre/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/hypre/default.nix

diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
new file mode 100644
index 000000000000..104533ff0d6d
--- /dev/null
+++ b/pkgs/development/libraries/science/math/hypre/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, mpi
+, gfortran
+}:
+
+stdenv.mkDerivation rec {
+  name = "hypre-${version}";
+  version = "2.15.1";
+
+  src = fetchFromGitHub {
+    owner = "hypre-space";
+    repo = "hypre";
+    rev = "v${version}";
+    sha256 = "1gha571flc6q513137q4416hzpzb6qn2b9hlp3swik5150m91bbb";
+  };
+
+  preConfigure = ''
+    cd src
+    asdfasdfasdfasdf # intentionally fail build
+  '';
+
+  buildInputs = [ mpi gfortran cmake ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/hypre-space/hypre;
+    description = "Library for preconditioners and solvers featuring multigrid methods for the solution of large, sparse linear systems of equations";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ costrouc ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbf62ba43521..c0a11c621901 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22003,6 +22003,10 @@ in
 
   gurobi = callPackage ../applications/science/math/gurobi { };
 
+  hypre = callPackage ../development/libraries/science/math/hypre {
+    mpi = openmpi;
+  };
+
   jags = callPackage ../applications/science/math/jags { };
 
   libbraiding = callPackage ../development/libraries/science/math/libbraiding { };
