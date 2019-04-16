From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] amrex: init at 19.04.2
Date: Tue, 16 Apr 2019 13:22:10 +0000
Message-ID: <59714.patch.c3bdb7296ea5@nixpkgs.nixlore.dev>
In-Reply-To: <59714@nixpkgs.nixlore.dev>
References: <59714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59714/commits/c3bdb7296ea5ccdb6c1d59feb1acc178d779bcf8
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/amrex/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/amrex/default.nix

diff --git a/pkgs/development/libraries/science/math/amrex/default.nix b/pkgs/development/libraries/science/math/amrex/default.nix
new file mode 100644
index 000000000000..e888b103c128
--- /dev/null
+++ b/pkgs/development/libraries/science/math/amrex/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, fetchFromGitHub
+, python
+, mpi
+, gfortran
+}:
+
+stdenv.mkDerivation rec {
+  name = "amrex-${version}";
+  version = "19.04.2";
+
+  src = fetchFromGitHub {
+    owner = "AMReX-Codes";
+    repo = "amrex";
+    rev = version;
+    sha256 = "0h22l4kmmblqvsy3rny5yp35fa13lhg3wn4b5fky0cqqwqwafzfd";
+  };
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  buildInputs = [ python mpi gfortran ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/AMReX-Codes/amrex;
+    description = "AMReX: Software Framework for Block Structured AMR";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ costrouc ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c263d011b5a8..9e1d5794dcd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21977,6 +21977,10 @@ in
 
   arpack = callPackage ../development/libraries/science/math/arpack { };
 
+  amrex = callPackage ../development/libraries/science/math/amrex {
+    mpi = openmpi;
+  };
+
   blas = callPackage ../development/libraries/science/math/blas { };
 
   brial = callPackage ../development/libraries/science/math/brial { };
