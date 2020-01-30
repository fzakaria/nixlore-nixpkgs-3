From: "Konstantinos Koukopoulos" <koukopoulos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kops: 1.15.0 -> 1.15.1 (#78821)
Date: Thu, 30 Jan 2020 21:12:01 +0000
Message-ID: <78915.patch.4c806dc7338c@nixpkgs.nixlore.dev>
In-Reply-To: <78915@nixpkgs.nixlore.dev>
References: <78915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78915/commits/4c806dc7338cd61418035ed2279bdad8ac2b46a2
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade the kops_1_15 attribute of kops to bring in the newest patch release (1.15.1) which includes many important bug fixes.
Full release notes here: https://github.com/kubernetes/kops/releases/tag/v1.15.1
---
 .../networking/cluster/kops/default.nix       |  4 +-
 .../libraries/highfive/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +++
 3 files changed, 59 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/highfive/default.nix

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 267f25f8bb58..e3b82152e6fa 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -67,7 +67,7 @@ in rec {
   };
 
   kops_1_15 = mkKops {
-    version = "1.15.0";
-    sha256 = "0sjas8pn0njl767b1y15g7cci2q3kxkxwmgr0wvs7vi3n1s1sf9d";
+    version = "1.15.1";
+    sha256 = "0iq2bqq6zv6sk2psar33c3smnz79rk5v623qx4kr5h47wnqvrfvj";
   };
 }
diff --git a/pkgs/development/libraries/highfive/default.nix b/pkgs/development/libraries/highfive/default.nix
new file mode 100644
index 000000000000..5c60a57c3fec
--- /dev/null
+++ b/pkgs/development/libraries/highfive/default.nix
@@ -0,0 +1,51 @@
+{
+  stdenv
+, fetchFromGitHub
+, cmake
+, boost
+, eigen
+, hdf5
+}:
+
+let
+  version = "2.1.1";
+  mpiSupport = hdf5.mpiSupport;
+  mpi = hdf5.mpi;
+in
+stdenv.mkDerivation {
+  pname = "highfive";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "BlueBrain";
+    repo = "HighFive";
+    rev = "b9b25da543145166b01bcca01c3cbedfcbd06307";
+    sha256 = "0ci9vv9laav5a3awrvvdrfc10z0n5baiav7q4lxxrzclgmla1nnc";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost eigen hdf5 ];
+
+  passthru = {
+    mpiSupport = mpiSupport;
+    inherit mpi;
+  };
+
+  cmakeFlags = [
+    "-DUSE_BOOST=ON"  # In the next release will be HIGHFIVE_USE_BOOST
+    "-DUSE_EIGEN=ON"  # In the next release will be HIGHFIVE_USE_EIGEN
+    "-DHIGHFIVE_EXAMPLES=OFF"
+    "-DHIGHFIVE_UNIT_TESTS=OFF"
+  ]
+  ++ (stdenv.lib.optionals mpiSupport [ "-DHIGHFIVE_PARALLEL_HDF5=ON" ]);
+
+  meta = with stdenv.lib; {
+    inherit version;
+    description = "Header-only C++ HDF5 interface";
+    license = licenses.boost;
+    homepage = https://bluebrain.github.io/HighFive/ ;
+    platforms = platforms.unix;
+    maintainers = with stdenv.lib.maintainers; [ robertodr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6992d4d4f9e..690408e0e3f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11914,6 +11914,12 @@ in
     libusb = libusb1;
   };
 
+  highfive = callPackage ../development/libraries/highfive { };
+
+  highfive-mpi = appendToName "mpi" (highfive.override {
+    hdf5 = hdf5-mpi;
+  });
+
   hiredis = callPackage ../development/libraries/hiredis { };
 
   hiredis-vip = callPackage ../development/libraries/hiredis-vip { };
