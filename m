From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrayfire-ml: init at 0.1.0
Date: Mon, 21 Oct 2019 08:31:13 +0000
Message-ID: <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
In-Reply-To: <71513@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513/commits/7095a53d2c21e960b8799d8bca6d1f83a2420d2a
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/arrayfire-ml/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/arrayfire-ml/default.nix

diff --git a/pkgs/development/libraries/arrayfire-ml/default.nix b/pkgs/development/libraries/arrayfire-ml/default.nix
new file mode 100644
index 000000000000..8a026ca35cb5
--- /dev/null
+++ b/pkgs/development/libraries/arrayfire-ml/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig, arrayfire }:
+
+stdenv.mkDerivation rec {
+  pname = "arrayfire-ml";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "arrayfire";
+    repo = "arrayfire-ml";
+    rev = "fde97a5bf157936c8d904d0c857c6cb3275ee527";
+    sha256 = "0ij6g36zcxqgcyhcy28ycg7jf1hgw4p9hv5l3jmkzis0yqnxm346";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  buildInputs = [ arrayfire ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mkdir -p $out/LICENSES
+    mkdir -p $out/share
+
+    cp libafml.so* $out/lib/.
+    cp -r include/ $out/.
+    cp LICENSE $out/LICENSES/BSD\ 3-Clause.txt
+    cp -r examples/ $out/share/.
+  '';
+
+  meta = with stdenv.lib; {
+    description = "C and C++ machine learning library built on top of the ArrayFire library";
+    longDescription = ''
+      ArrayFire ML is a C and C++ machine learning library built on top of the ArrayFire library.
+      This library leverages arrayfire's cross platform support to provide high performance machine learning algorithms for multi-core CPUs, NVIDIA and AMD GPUs, and other accelerators.
+    '';
+    license = licenses.bsd3;
+    homepage = "https://arrayfire.com/";
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ chessai ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d36a207ccd68..53007499ba77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10725,6 +10725,8 @@ in
     stdenv = gcc6Stdenv;
   };
 
+  arrayfire-ml = callPackage ../development/libraries/arrayfire-ml { };
+
   arrow-cpp = callPackage ../development/libraries/arrow-cpp ({
     gtest = gtest.override { static = true; };
   } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
