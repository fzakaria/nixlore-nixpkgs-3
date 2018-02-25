From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pyarrow: init at 0.8.0
Date: Sun, 25 Feb 2018 22:51:12 +0000
Message-ID: <35589.patch.90c3c6d55af4@nixpkgs.nixlore.dev>
In-Reply-To: <35589@nixpkgs.nixlore.dev>
References: <35589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35589/commits/90c3c6d55af44069d009647259ad4c69d6df2fe7
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/snappy/default.nix |   4 +-
 .../python-modules/pyarrow/default.nix        | 119 ++++++++++++++++++
 pkgs/tools/compression/lz4/default.nix        |  10 +-
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 129 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyarrow/default.nix

diff --git a/pkgs/development/libraries/snappy/default.nix b/pkgs/development/libraries/snappy/default.nix
index 8f37302cec50..384a9892b7b5 100644
--- a/pkgs/development/libraries/snappy/default.nix
+++ b/pkgs/development/libraries/snappy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake }:
+{ stdenv, fetchFromGitHub, cmake, withStatic ? false }:
 
 stdenv.mkDerivation rec {
   name = "snappy-${version}";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" "-DCMAKE_SKIP_BUILD_RPATH=OFF" ];
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" "-DCMAKE_SKIP_BUILD_RPATH=OFF" ] ++ (if withStatic then ["-DBUILD_SHARED_LIBS=OFF"] else []);
 
   checkTarget = "test";
 
diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
new file mode 100644
index 000000000000..894e9bbafff7
--- /dev/null
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -0,0 +1,119 @@
+{ stdenv
+, pkgs
+, fetchFromGitHub
+, buildPythonPackage
+, numpy
+, cmake
+, boost
+, zlib
+, thrift
+, python
+, cython
+, setuptools_scm
+, pytest
+, pandas
+, six
+}:
+let
+pythonWithDeps = python.buildEnv.override {
+  extraLibs = [ numpy ];
+  ignoreCollisions = true;
+};
+staticSnappy = pkgs.snappy.override { withStatic = true; };
+staticLz4 = pkgs.lz4.override { withStatic = true; };
+arrow = stdenv.mkDerivation {
+  name = "arrow";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "arrow";
+    rev = "apache-arrow-0.8.0";
+    sha256 = "0ggbbvmfwn1bqv8f4j4xsj4s22l9cnx94b2vj4ybr295w0d7ixp5";
+  };
+  preConfigure = ''
+    cd cpp
+  '';
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=release"
+    "-DARROW_PYTHON=ON"
+    # plasma has a compile error with flatbuffers
+    "-DARROW_PLASMA=OFF"
+
+    # TODO: The disabled compression codecs require static builds as
+    # well which is not generally supported in nixpkgs.
+    "-DARROW_WITH_BROTLI=OFF"
+    "-DARROW_WITH_ZSTD=OFF"
+    "-DARROW_WITH_ZLIB=OFF"
+    "-DARROW_BUILD_TESTS=OFF"
+    "-DSNAPPY_INCLUDE_DIR=${staticSnappy.dev}/include"
+    "-DSNAPPY_HOME=${staticSnappy}"
+    "-DLZ4_HOME=${staticLz4.dev}"
+    "-DLZ4_STATIC_LIB=${staticLz4}/lib/liblz4.a"
+    "-DFLATBUFFERS_HOME=${pkgs.flatbuffers}"
+    "-DRAPIDJSON_HOME=${pkgs.rapidjson}"
+  ];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    boost
+    pythonWithDeps
+  ];
+};
+parquetCpp = stdenv.mkDerivation {
+  name = "parquet-cpp";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "parquet-cpp";
+    rev = "f13c61fd4447bee82ffc5807a03b8ba01960430a";
+    sha256 = "13maczzhb8bkaws4rpyp1hvb92l1izb9cm95h2dzsvaf5p52z6bh";
+  };
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=release"
+    "-DPARQUET_BUILD_BENCHMARKS=off"
+    "-DPARQUET_BUILD_EXECUTABLES=off"
+    "-DPARQUET_BUILD_TESTS=off"
+    "-DTHRIFT_INCLUDE_DIR='${pkgs.thrift}/include'"
+    "-DTHRIFT_STATIC_LIB='${pkgs.thrift}/lib/libthrift.a'"
+    "-DTHRIFT_COMPILER='${pkgs.thrift}/bin/thrift'"
+    "-DARROW_HOME=${arrow}"
+  ];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    boost
+    (pkgs.thrift.override { withStatic = true; })
+  ];
+};
+in buildPythonPackage rec {
+  # Loosely based on the instructions here: https://arrow.apache.org/docs/python/development.html
+  name = "${pname}-${version}";
+  pname = "pyarrow";
+  version = "0.8.0";
+
+  src = arrow.src;
+
+  preBuild = ''
+    pushd python
+    export ARROW_HOME=${arrow}
+    export PARQUET_HOME=${parquetCpp}
+    ${python.executable} setup.py build_ext --build-type=release --with-parquet --inplace
+  '';
+
+  propagatedBuildInputs = [ numpy six ];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    cython
+    setuptools_scm
+    pytest
+    pandas
+  ];
+
+  checkPhase = ''
+    # test requires gzip which hasn't been enabled yet:
+    substituteInPlace pyarrow/tests/test_io.py --replace 'test_compress_decompress' '_test_disabled'
+    substituteInPlace pyarrow/tests/test_parquet.py --replace 'test_pandas_parquet_configuration_options' '_test_disabled'
+    py.test -v .
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Apache Arrow is a cross-language development platform for in-memory data.";
+    homepage = "https://arrow.apache.org/";
+  };
+}
diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 04c83fa03fcf..a02df3a4b894 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, valgrind }:
+{ stdenv, fetchFromGitHub, valgrind, withStatic ? false }:
 
 stdenv.mkDerivation rec {
   name = "lz4-${version}";
@@ -17,15 +17,17 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  makeFlags = [ "PREFIX=$(out)" "INCLUDEDIR=$(dev)/include" ];
+  makeFlags = let static = if withStatic then "yes" else "no"; in [
+    "PREFIX=$(out)"
+    "INCLUDEDIR=$(dev)/include"
+    "BUILD_STATIC=${static}"
+  ];
 
   doCheck = false; # tests take a very long time
   checkTarget = "test";
 
   patches = [ ./install-on-freebsd.patch ] ;
 
-  postInstall = "rm $out/lib/*.a";
-
   meta = with stdenv.lib; {
     description = "Extremely fast compression algorithm";
     longDescription = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcb716d5440f..f557ca4ec616 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -623,6 +623,8 @@ in {
 
   arrow = callPackage ../development/python-modules/arrow { };
 
+  pyarrow = callPackage ../development/python-modules/pyarrow { };
+
   async = buildPythonPackage rec {
     name = "async-0.6.1";
     disabled = isPy3k;
