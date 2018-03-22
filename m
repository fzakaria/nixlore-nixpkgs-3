From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tensorflow: enable Darwin building
Date: Thu, 22 Mar 2018 03:57:18 +0000
Message-ID: <37608.patch.e215aef44365@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608/commits/e215aef443654a2871c3d340539c95a9e43922f4
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bazel cc/cxx hacks on darwin
---
 .../python-modules/tensorflow/default.nix     | 29 +++++++++++++++++--
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 85dd30118cc3..74c9eae7c107 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -11,6 +11,8 @@
 , sse42Support ? false
 , avx2Support ? false
 , fmaSupport ? false
+
+, Accelerate, IOKit, Security
 }:
 
 assert cudaSupport -> nvidia_x11 != null
@@ -58,7 +60,8 @@ let
     nativeBuildInputs = [ swig which ];
 
     buildInputs = [ python jemalloc openmpi glibcLocales numpy ]
-      ++ lib.optionals cudaSupport [ cudatoolkit cudnn nvidia_x11 ];
+      ++ lib.optionals cudaSupport [ cudatoolkit cudnn nvidia_x11 ]
+      ++ lib.optionals stdenv.isDarwin [ Accelerate IOKit Security ];
 
     preConfigure = ''
       patchShebangs configure
@@ -88,7 +91,10 @@ let
 
     hardeningDisable = [ "all" ];
 
+    # monolithic config generates a single tensorflow .so, which resolves linking issues on Darwin
+    # See https://github.com/tensorflow/tensorflow/blob/37aa430d84ced579342a4044c89c236664be7f68/configure.py#L1228
     bazelFlags = [ "--config=opt" ]
+                 ++ lib.optional stdenv.isDarwin "--config=monolithic"
                  ++ lib.optional sse42Support "--copt=-msse4.2"
                  ++ lib.optional avx2Support "--copt=-mavx2"
                  ++ lib.optional fmaSupport "--copt=-mfma"
@@ -105,11 +111,30 @@ let
     };
 
     buildAttrs = {
+      # Here we use `declare` to solidify the environment (NIX_CFLAGS_COMPILE, etc) for when cc/cxx/ld is called
+      # It's gross but it works!
+      # We also set CC to `CC || CXX` since Bazel invokes CC for C++ files occasionally
       preBuild = ''
         patchShebangs .
         find -type f -name CROSSTOOL\* -exec sed -i \
           -e 's,/usr/bin/ar,${binutils.bintools}/bin/ar,g' \
           {} \;
+      '' + lib.optionalString stdenv.isDarwin ''
+        export CC="$(pwd)/cc.sh"
+        export CXX="$(pwd)/cxx.sh"
+        export LD="$(pwd)/ld.sh"
+
+        echo "#!/usr/bin/env bash" >> test.sh
+        chmod +x test.sh
+        declare -px >> test.sh
+        cp test.sh cc.sh
+        cp test.sh cxx.sh
+        cp test.sh ld.sh
+
+        echo "(clang \"\$@\" ) || (clang++ \"\$@\" )" >> cc.sh
+        echo "export isCpp=1; export cppInclude=1" >> cxx.sh
+        echo "(clang++ \"\$@\") " >> cxx.sh
+        echo "(ld \"\$@\") " >> ld.sh
       '';
 
       installPhase = ''
@@ -150,6 +175,6 @@ in buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ jyp abbradar ];
     platforms = with platforms; if cudaSupport then linux else linux ++ darwin;
-    broken = !(xlaSupport -> cudaSupport);
+    broken = !(xlaSupport -> cudaSupport) || (stdenv.isDarwin && cudaSupport);
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e11a541a2515..072d49b42368 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19781,6 +19781,8 @@ EOF
     inherit (pkgs.linuxPackages) nvidia_x11;
     cudatoolkit = pkgs.cudatoolkit9;
     cudnn = pkgs.cudnn_cudatoolkit9;
+
+    inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate IOKit Security;
   };
 
   tensorflowWithoutCuda = self.tensorflow.override {
