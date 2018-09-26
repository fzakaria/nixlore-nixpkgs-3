From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lc0: init at 0.18.0-rc1
Date: Wed, 26 Sep 2018 14:38:38 +0000
Message-ID: <47392.patch.efdf2a61263d@nixpkgs.nixlore.dev>
In-Reply-To: <47392@nixpkgs.nixlore.dev>
References: <47392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47392/commits/efdf2a61263d1dfa94cb64f7c9652ed015cc34da
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lc0/default.nix      | 78 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix | 21 +++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/games/lc0/default.nix

diff --git a/pkgs/games/lc0/default.nix b/pkgs/games/lc0/default.nix
new file mode 100644
index 000000000000..94d4a1c20dee
--- /dev/null
+++ b/pkgs/games/lc0/default.nix
@@ -0,0 +1,78 @@
+{
+  stdenv, fetchFromGitHub,
+  meson, ninja, pkgconfig,
+  zlib, ispc,
+  protobuf, protobufc, gtest,
+  buildBackends ? true,
+  useCUDA ? false, cudatoolkit ? null, cudnn ? null,
+  useOpenCL ? false, opencl-headers ? null, ocl-icd ? null,
+  useOpenBLAS ? false, openblas ? null
+}:
+let
+  pname = "lc0";
+  version = "0.18.0-rc1";
+  optionals = stdenv.lib.optionals;
+in
+
+assert buildBackends -> useCUDA || useOpenBLAS || useOpenCL;
+assert useCUDA -> cudatoolkit != null && cudnn != null;
+assert (useOpenBLAS || useOpenCL) -> openblas != null;
+assert useOpenCL -> opencl-headers != null && ocl-icd != null;
+
+stdenv.mkDerivation {
+  inherit pname version;
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "LeelaChessZero";
+    repo = pname;
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "18m5hmhc770b0m1p2ni8pl4dy9q81120cjxz9sag25inwn5vybc0";
+  };
+
+  nativeBuildInputs = [
+    meson ninja pkgconfig
+    zlib
+    protobuf protobufc ispc gtest
+    cudnn cudatoolkit
+    openblas
+    ocl-icd opencl-headers
+  ];
+
+  mesonFlags = [
+    "-Dbuild_backends=${if buildBackends then "true" else "false"}"
+  ] ++ optionals useCUDA [
+    # Cuda needs cudalibdirs set to a merger of the two cuda packages. Broken for now.
+    "-Dcuda=true"
+    "-Dcudnn_libdirs=${cudatoolkit}/lib"
+  ] ++ optionals useOpenBLAS [
+    "-Dblas=true"
+  ] ++ optionals (useOpenCL || useOpenBLAS) [
+    "-Dopenblas_libdirs=${openblas}/lib"
+  ] ++ optionals useOpenCL [
+    "-Dopencl=true"
+    "-Dopencl_libdirs=${ocl-icd}/lib"
+    "-Dopencl_include=${opencl-headers}/include"
+  ];
+
+  doCheck = gtest != null;
+  checkPhase = ''
+    for test in /build/source/build/*_test
+    do
+      $test
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = ''
+      Lc0 is a UCI-compliant chess engine designed to play chess via neural
+      network, specifically those of the LeelaChessZero project.
+    '';
+    homepage = https://lczero.org/;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ synthetica ];
+    platforms = platforms.linux;
+    broken = useCUDA;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dba68f348d24..abc0201246e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20350,6 +20350,27 @@ with pkgs;
 
   kobodeluxe = callPackage ../games/kobodeluxe { };
 
+  lc0-cuda = callPackage ../games/lc0 {
+    useCUDA = true;
+    cudatoolkit = cudatoolkit;
+    cudnn = cudnn;
+  };
+
+  lc0-openblas = callPackage ../games/lc0 {
+    useOpenBLAS = true;
+    inherit openblas;
+  };
+
+  lc0-opencl = callPackage ../games/lc0 {
+    useOpenCL = true;
+    inherit opencl-headers ocl-icd;
+  };
+
+  lc0-random = callPackage ../games/lc0 {
+    buildBackends = false;
+  };
+
+
   lgogdownloader = callPackage ../games/lgogdownloader { };
 
   liberal-crime-squad = callPackage ../games/liberal-crime-squad { };
