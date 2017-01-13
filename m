From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow: add 0.12.0
Date: Fri, 13 Jan 2017 10:48:05 +0000
Message-ID: <21854.patch.4571fd19c852@nixpkgs.nixlore.dev>
In-Reply-To: <21854@nixpkgs.nixlore.dev>
References: <21854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21854/commits/4571fd19c8524f9a93508f979b55a3e7385d4bf6
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.1.nix | 43 +++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 pkgs/top-level/python-packages.nix          | 83 +++++++++++++++++++--
 3 files changed, 121 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/protobuf/3.1.nix

diff --git a/pkgs/development/libraries/protobuf/3.1.nix b/pkgs/development/libraries/protobuf/3.1.nix
new file mode 100644
index 000000000000..ccdbd80bc8a7
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/3.1.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub , autoreconfHook, zlib, gmock }:
+
+stdenv.mkDerivation rec {
+  name = "protobuf-${version}";
+
+  version = "3.1.0";
+  # make sure you test also -A pythonPackages.protobuf
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "protobuf";
+    rev = "v${version}";
+    sha256 = "0qlvpsmqgh9nw0k4zrxlxf75pafi3p0ahz99v6761b903y8qyv4i";
+  };
+
+  postPatch = ''
+    rm -rf gmock
+    cp -r ${gmock.source} gmock
+    chmod -R a+w gmock
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace src/google/protobuf/testing/googletest.cc \
+      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
+  '';
+
+  buildInputs = [ autoreconfHook zlib ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "Google's data interchange format";
+    longDescription =
+      ''Protocol Buffers are a way of encoding structured data in an efficient
+        yet extensible format. Google uses Protocol Buffers for almost all of
+        its internal RPC protocols and file formats.
+      '';
+    license = stdenv.lib.licenses.bsd3;
+    platforms = stdenv.lib.platforms.unix;
+    homepage = https://developers.google.com/protocol-buffers/;
+  };
+
+  passthru.version = version;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2017f6e4faec..a3f6e2d86f46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9198,6 +9198,7 @@ in
 
   protobuf = protobuf2_6;
   protobuf3_0 = lowPrio (callPackage ../development/libraries/protobuf/3.0.nix { });
+  protobuf3_1 = lowPrio (callPackage ../development/libraries/protobuf/3.1.nix { });
   # 3.0.0-beta-2 is only introduced for tensorflow. remove this version when tensorflow is moved to 3.0.
   protobuf3_0_0b2 = lowPrio (callPackage ../development/libraries/protobuf/3.0.0-beta-2.nix { });
   protobuf2_6 = callPackage ../development/libraries/protobuf/2.6.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39affe6bac49..8032bd35cb0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1025,6 +1025,26 @@ in modules // {
     };
   };
 
+  funcsigs1 = buildPythonPackage rec {
+    name = "funcsigs-1.0.0";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/f/funcsigs/${name}.tar.gz";
+      sha256 = "0qvmlyv9a7c9pf6zy5nj11xi0sin4ljxqwn51s94wa3wlzagj413";
+    };
+
+    buildInputs = with self; [
+      unittest2 ordereddict
+    ];
+
+    meta = with pkgs.stdenv.lib; {
+      description = "Python function signatures from PEP362 for Python 2.6, 2.7 and 3.2+";
+      homepage = "https://github.com/aliles/funcsigs";
+      maintainers = with maintainers; [ garbas ];
+      license = licenses.asl20;
+    };
+  };
+
   apscheduler = buildPythonPackage rec {
     name = "APScheduler-3.0.4";
     disabled = !isPy27;
@@ -11513,7 +11533,7 @@ in modules // {
 
   google_apputils = buildPythonPackage rec {
     name = "google-apputils-0.4.1";
-    disabled = isPy3k;
+    # disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/g/google-apputils/${name}.tar.gz";
@@ -13733,6 +13753,28 @@ in modules // {
     };
   });
 
+  mock20 = buildPythonPackage (rec {
+    name = "mock-2.0.0";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/mock/${name}.tar.gz";
+      sha256 = "1flbpksir5sqrvq2z0dp8sl4bzbadg21sj4d42w3klpdfvgvcn5i";
+    };
+
+    buildInputs = with self; [ unittest2 ];
+    propagatedBuildInputs = with self; [ funcsigs1 six pbr ];
+
+    checkPhase = ''
+      ${python.interpreter} -m unittest discover
+    '';
+
+    meta = {
+      description = "Mock objects for Python";
+      homepage = http://python-mock.sourceforge.net/;
+      license = stdenv.lib.licenses.bsd2;
+    };
+  });
+
   modestmaps = buildPythonPackage rec {
     name = "ModestMaps-1.4.6";
 
@@ -18275,12 +18317,14 @@ in modules // {
 
   protobuf = self.protobuf2_6;
   protobuf3_0 = (self.protobufBuild pkgs.protobuf3_0).override { doCheck = false; };
+  protobuf3_1 = (self.protobufBuild pkgs.protobuf3_1).override { doCheck = false; };
   protobuf3_0_0b2 = (self.protobufBuild pkgs.protobuf3_0_0b2).override { doCheck = false; };
   protobuf2_6 = self.protobufBuild pkgs.protobuf2_6;
   protobuf2_5 = self.protobufBuild pkgs.protobuf2_5;
   protobufBuild = protobuf: buildPythonPackage rec {
     inherit (protobuf) name src;
-    disabled = isPy3k || isPyPy;
+
+    disabled = /* isPy3K || */ isPyPy;
 
     propagatedBuildInputs = with self; [ protobuf google_apputils ];
 
@@ -29586,19 +29630,46 @@ in modules // {
   # bazel. Untangling it and building the wheel from source is an open
   # problem.
 
-  tensorflow = self.tensorflowNoGpuSupport;
+  tensorflow = self.tensorflow_nogpu;
+  tensorflow012 = self.tensorflow_nogpu_012;
 
-  tensorflowNoGpuSupport = buildPythonPackage rec {
+  tensorflow_nogpu = buildPythonPackage rec {
     name = "tensorflow";
     version = "0.9.0";
     format = "wheel";
 
     src = pkgs.fetchurl {
       url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow-${version}-cp27-none-linux_x86_64.whl";
-      sha256 = "15v7iyry8bmp5wcc1rr4bkp80f3887rl99zqf8pys5bad4gldbkh";
+      sha256 = "0wfy4kingprr5vk7xv4wzx9jmx0wxmh80x633r0ls5pzzw16s21l";
+    };
+
+    propagatedBuildInputs = with self; [ numpy six protobuf3_0_0b2 pkgs.swig mock ];
+
+    preFixup = ''
+      RPATH="${stdenv.lib.makeLibraryPath [ pkgs.gcc.cc.lib pkgs.zlib ]}"
+      find $out -name '*.so' -exec patchelf --set-rpath "$RPATH" {} \;
+    '';
+
+    doCheck = false;
+
+    meta = {
+      description = "TensorFlow helps the tensors flow (no gpu support)";
+      homepage = http://tensorflow.org;
+      license = licenses.asl20;
+    };
+  };
+
+  tensorflow_nogpu_012 = buildPythonPackage rec {
+    name = "tensorflow";
+    version = "0.12.0";
+    format = "wheel";
+
+    src = pkgs.fetchurl {
+      url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow-${version}-cp35-cp35m-linux_x86_64.whl";
+      sha256 = "1038axqac5bprg407ibx5bsmlbkkil69kprspjgwc1rkpwnbg72b";
     };
 
-    propagatedBuildInputs = with self; [ numpy six protobuf3_0_0b2 pkgs.swig ];
+    propagatedBuildInputs = with self; [ numpy six protobuf3_1 pkgs.swig mock20 ];
 
     preFixup = ''
       RPATH="${stdenv.lib.makeLibraryPath [ pkgs.gcc.cc.lib pkgs.zlib ]}"
