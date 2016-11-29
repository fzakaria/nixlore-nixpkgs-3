From: "Tim Nieradzik" <tim@metastack.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Tue, 29 Nov 2016 14:07:32 +0000
Message-ID: <20794.patch.69c9298259c2@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794/commits/69c9298259c21ef52c41b3e6f9f1b760ffa8ee41
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/protobuf/3.0.0-beta-2.nix       |  6 --
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            | 96 ++++++++++++-------
 3 files changed, 60 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/libraries/protobuf/3.0.0-beta-2.nix

diff --git a/pkgs/development/libraries/protobuf/3.0.0-beta-2.nix b/pkgs/development/libraries/protobuf/3.0.0-beta-2.nix
deleted file mode 100644
index 26b829669b8e..000000000000
--- a/pkgs/development/libraries/protobuf/3.0.0-beta-2.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.0.0-beta-2";
-  sha256 = "0cbr1glgma5vakabsjwcs41pcnn8yphhn037l0zd121zb9gdaqc1";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d9a1f1eb12e..e8029d4312ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8911,8 +8911,6 @@ in
 
   protobuf = protobuf2_6;
   protobuf3_0 = lowPrio (callPackage ../development/libraries/protobuf/3.0.nix { });
-  # 3.0.0-beta-2 is only introduced for tensorflow. remove this version when tensorflow is moved to 3.0.
-  protobuf3_0_0b2 = lowPrio (callPackage ../development/libraries/protobuf/3.0.0-beta-2.nix { });
   protobuf3_1 = callPackage ../development/libraries/protobuf/3.1.nix { };
   protobuf2_6 = callPackage ../development/libraries/protobuf/2.6.nix { };
   protobuf2_5 = callPackage ../development/libraries/protobuf/2.5.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f80851d8ba6..897b2fed4f1c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18925,15 +18925,15 @@ in {
   });
 
   protobuf = self.protobuf2_6;
+  protobuf3_1 = (self.protobufBuild pkgs.protobuf3_1).override { doCheck = false; };
   protobuf3_0 = (self.protobufBuild pkgs.protobuf3_0).override { doCheck = false; };
-  protobuf3_0_0b2 = (self.protobufBuild pkgs.protobuf3_0_0b2).override { doCheck = false; };
   protobuf2_6 = self.protobufBuild pkgs.protobuf2_6;
   protobuf2_5 = self.protobufBuild pkgs.protobuf2_5;
   protobufBuild = protobuf: buildPythonPackage rec {
     inherit (protobuf) name src;
-    isV2_6 = versionAtLeast protobuf.version "2.6.0";
-    isV3_0 = versionAtLeast protobuf.version "3.0";
-    pythonVersionSupported = isV2_6 || (isV3_0 && isPy3k);
+    geV2_6 = versionAtLeast protobuf.version "2.6.0";
+    geV3_0 = versionAtLeast protobuf.version "3.0";
+    pythonVersionSupported = (geV3_0 && isPy3k) || geV2_6;
     disabled = !pythonVersionSupported || isPyPy;
 
     propagatedBuildInputs = with self; [ protobuf six ];
@@ -18945,18 +18945,18 @@ in {
       cd python
     '';
 
-    preConfigure = optionalString isV2_6 ''
+    preConfigure = optionalString geV2_6 ''
       PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=cpp
       PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION_VERSION=2
     '';
 
-    checkPhase = if isV2_6 then ''
+    checkPhase = if geV2_6 then ''
       ${python.executable} setup.py google_test --cpp_implementation
     '' else ''
       ${python.executable} setup.py test
     '';
 
-    installFlags = optional isV2_6 "--install-option='--cpp_implementation'";
+    installFlags = optional geV2_6 "--install-option='--cpp_implementation'";
 
     doCheck = true;
 
@@ -30447,28 +30447,46 @@ in {
     };
   };
 
-  # tensorflow is built from a downloaded wheel, because the upstream
-  # project's build system is an arcane beast based on
-  # bazel. Untangling it and building the wheel from source is an open
-  # problem.
+  # TensorFlow is built from a downloaded wheel, because the upstream
+  # project's build system is an arcane beast based on bazel. Untangling
+  # it and building the wheel from source is an open problem.
 
-  tensorflow = self.tensorflowNoGpuSupport;
+  tensorflow = self.tensorflowWithoutCuda;
 
-  tensorflowNoGpuSupport = buildPythonPackage rec {
+  tensorflowWithoutCuda = buildPythonPackage rec {
     name = "tensorflow";
-    version = "0.10.0";
+    version = "0.12.0rc0";
     format = "wheel";
-
-    src = pkgs.fetchurl {
-      url = if stdenv.isDarwin then
-        "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-py2-none-any.whl" else
-        "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow-${version}-cp27-none-linux_x86_64.whl";
-      sha256 = if stdenv.isDarwin then
-        "1gjybh3j3rn34bzhsxsfdbqgsr4jh50qyx2wqywvcb24fkvy40j9" else
-        "0g05pa4z6kdy0giz7hjgjgwf4zzr5l8cf1zh247ymixlikn3fnpx";
-    };
-
-    propagatedBuildInputs = with self; [ numpy six protobuf3_0_0b2 pkgs.swig mock];
+    disabled = !(isPy35 || isPy27);
+    pythonVersion =
+      if isPy35 then (
+        if stdenv.isDarwin then "py3-none"
+        else                    "cp35-cp35m"
+      )
+      else (
+        if stdenv.isDarwin then "py2-none"
+        else                    "cp27-none"
+      );
+
+    src = pkgs.fetchurl {
+      url =
+        if stdenv.isDarwin then
+          "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-${pythonVersion}-any.whl"
+        else
+          "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow-${version}-${pythonVersion}-linux_x86_64.whl";
+
+      sha256 =
+        if isPy35 then (
+          if stdenv.isDarwin then "1qs7ghc62vjffv41349a164ch97kgipfcs6a2ynnjag0f4cn7n4w"
+          else                    "1c09s9pj9w9z7qqi2b55smj71nmlmszcrrqsqc0xm20x16fahpkv"
+        )
+        else (
+          if stdenv.isDarwin then "04wvpp9gjcsh56gpsajh2mrrr01v9pfkh7xzah34h2jwvz3hdbzy"
+          else                    "15r5s6wncz6a8vgz8f005nbfzdvkwbc0rg8j7lk31g6xcn8a3q1h"
+        );
+    };
+
+    propagatedBuildInputs = with self; [ numpy six protobuf3_1 pkgs.swig mock ];
 
     preFixup = ''
       RPATH="${stdenv.lib.makeLibraryPath [ pkgs.gcc.cc.lib pkgs.zlib ]}"
@@ -30478,33 +30496,39 @@ in {
     doCheck = false;
 
     meta = {
-      description = "TensorFlow helps the tensors flow (no gpu support)";
+      description = "Library for numerical computation using data flow graph (without CUDA support)";
       homepage = http://tensorflow.org;
       license = licenses.asl20;
       platforms = with platforms; linux ++ darwin;
     };
   };
 
-  tensorflowCuDNN = buildPythonPackage rec {
+  tensorflowWithCuda = buildPythonPackage rec {
     name = "tensorflow";
-    version = "0.11.0rc0";
+    version = "0.12.0rc0";
     format = "wheel";
+    disabled = !(isPy35 || isPy27);
+    pythonVersion =
+      if isPy35 then "cp35-cp35m"
+      else           "cp27-none";
 
     src = pkgs.fetchurl {
-      url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow-${version}-cp27-none-linux_x86_64.whl";
-      sha256 = "1r8zlz95sw7bnjzg5zdbpa9dj8wmp8cvvgyl9sv3amsscagnnfj5";
+      url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-${version}-${pythonVersion}-linux_x86_64.whl";
+      sha256 =
+        if isPy35 then "1ssjvgnwy4z6nqb3mcazw3lx6vffvdrmibm49fvnh5di7i88adms"
+        else           "0fw5bkfs3k94z7pf1h6zbf9g8nz7pqfa7ynq95qqdw7dqxpr2zy9";
     };
 
     buildInputs = with self; [ pkgs.swig ];
-    propagatedBuildInputs = with self; [ numpy six protobuf3_0 pkgs.cudatoolkit75 pkgs.cudnn5_cudatoolkit75 pkgs.gcc49 self.mock ];
+    propagatedBuildInputs = with self; [ numpy six protobuf3_1 pkgs.cudatoolkit8 pkgs.cudnn51_cudatoolkit80 pkgs.gcc49 self.mock ];
 
     # Note that we need to run *after* the fixup phase because the
     # libraries are loaded at runtime. If we run in preFixup then
-    # patchelf --shrink-rpath will remove the cuda libraries.
+    # patchelf --shrink-rpath will remove the CUDA libraries.
     postFixup = let rpath = stdenv.lib.makeLibraryPath [
       pkgs.gcc49.cc.lib
-      pkgs.zlib pkgs.cudatoolkit75
-      pkgs.cudnn5_cudatoolkit75
+      pkgs.zlib pkgs.cudatoolkit8
+      pkgs.cudnn51_cudatoolkit80
       pkgs.linuxPackages.nvidia_x11
     ]; in ''
       find $out -name '*.so' -exec patchelf --set-rpath "${rpath}" {} \;
@@ -30513,10 +30537,10 @@ in {
     doCheck = false;
 
     meta = {
-      description = "TensorFlow helps the tensors flow (no gpu support)";
+      description = "Library for numerical computation using data flow graph (with CUDA support)";
       homepage = http://tensorflow.org;
       license = licenses.asl20;
-      platforms   = platforms.linux;
+      platforms = platforms.linux;
     };
   };
 
