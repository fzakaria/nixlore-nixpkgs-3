From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyarrow fails to build
Date: Thu, 04 Apr 2019 16:19:06 +0000
Message-ID: <58717.c479966068@nixpkgs.nixlore.dev>
In-Reply-To: <58717@nixpkgs.nixlore.dev>
References: <58717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58717#issuecomment-479966068
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just updated to the latest nixpkgs-unstable (nixpkgs-19.09pre173720.d73f16d6767) and the issue is still there. Here is the full log:

```
installing 'python3.7-pyarrow-0.12.0'
these derivations will be built:
  /nix/store/mvb29j4y0gf64iplfr0yqsb4ab40jy45-python3.7-pyarrow-0.12.0.drv
building '/nix/store/mvb29j4y0gf64iplfr0yqsb4ab40jy45-python3.7-pyarrow-0.12.0.drv'...
unpacking sources
unpacking source archive /nix/store/390k5asmkcn9m3f42jk1jm42kqabsg8b-apache-arrow-0.12.0.tar.gz
source root is apache-arrow-0.12.0/python
setting SOURCE_DATE_EPOCH to timestamp 1547609759 of file apache-arrow-0.12.0/python/setup.py
patching sources
configuring
building
running build_ext
creating build
creating build/temp.linux-x86_64-3.7
-- Running cmake for pyarrow
cmake -DCMAKE_INSTALL_RPATH=/nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DPYTHON_EXECUTABLE=/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3.7  -DPYARROW_BUILD_PARQUET=on -DPYARROW_BOOST_USE_SHARED=on -DCMAKE_BUILD_TYPE=release /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python
-- The C compiler identification is GNU 7.4.0
-- The CXX compiler identification is GNU 7.4.0
-- Check for working C compiler: /nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/gcc
-- Check for working C compiler: /nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Compiler command: env LANG=C /nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/g++ -v
-- Compiler version: Using built-in specs.
COLLECT_GCC=/nix/store/d4n93jn9fdq8fkmkm1q8f32lfagvibjk-gcc-7.4.0/bin/g++
COLLECT_LTO_WRAPPER=/nix/store/d4n93jn9fdq8fkmkm1q8f32lfagvibjk-gcc-7.4.0/libexec/gcc/x86_64-unknown-linux-gnu/7.4.0/lto-wrapper
Target: x86_64-unknown-linux-gnu
Configured with:
Thread model: posix
gcc version 7.4.0 (GCC)

-- Compiler id: GNU
Selected compiler gcc 7.4.0
-- Performing Test CXX_SUPPORTS_SSE4_2
-- Performing Test CXX_SUPPORTS_SSE4_2 - Success
-- Performing Test CXX_SUPPORTS_ALTIVEC
-- Performing Test CXX_SUPPORTS_ALTIVEC - Failed
-- Performing Test CXX_SUPPORTS_ARMCRC
-- Performing Test CXX_SUPPORTS_ARMCRC - Failed
Using optional gold linker (version 1.16)
Configured for RELEASE build (set with cmake -DCMAKE_BUILD_TYPE={release,debug,...})
-- Build Type: RELEASE
-- Build output directory: /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/temp.linux-x86_64-3.7/release
-- Found PythonInterp: /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3.7 (found version "3.7.2")
-- Searching for Python libs in /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib64;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/python3.7/config-3.7m-x86_64-linux-gnu
-- Looking for python3.7m
-- Found Python lib /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/libpython3.7m.so
-- Found PythonLibs: /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/libpython3.7m.so
-- Found NumPy: version "1.16.1" /nix/store/rxvw3i2kmnjc3yc41xg4xfc0k2sygr2c-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/include
-- Searching for Python libs in /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib64;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/python3.7/config-3.7m-x86_64-linux-gnu
-- Looking for python3.7m
-- Found Python lib /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/libpython3.7m.so
-- Found PkgConfig: /nix/store/zvxm5v15q3gpg49f482qxy06a28ry8hv-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found the Arrow core library: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow.so
-- Found the Arrow Python library: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow_python.so
Added shared library dependency arrow_shared: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow.so
Added shared library dependency arrow_python_shared: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow_python.so
-- Found the Parquet library: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libparquet.so
Added shared library dependency parquet_shared: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libparquet.so
-- Configuring done
-- Generating done
-- Build files have been written to: /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/temp.linux-x86_64-3.7
-- Finished cmake for pyarrow
-- Running cmake --build for pyarrow
cmake --build . --config release --
Scanning dependencies of target lib_pyx
[ 11%] Compiling Cython CXX source for lib...
[ 11%] Built target lib_pyx
Scanning dependencies of target lib
[ 22%] Building CXX object CMakeFiles/lib.dir/lib.cpp.o
[ 33%] Linking CXX shared module release/lib.cpython-37m-x86_64-linux-gnu.so
[ 33%] Built target lib
Scanning dependencies of target _csv_pyx
[ 44%] Compiling Cython CXX source for _csv...
[ 44%] Built target _csv_pyx
Scanning dependencies of target _csv
[ 55%] Building CXX object CMakeFiles/_csv.dir/_csv.cpp.o
[ 66%] Linking CXX shared module release/_csv.cpython-37m-x86_64-linux-gnu.so
[ 66%] Built target _csv
Scanning dependencies of target _parquet_pyx
[ 77%] Compiling Cython CXX source for _parquet...
[ 77%] Built target _parquet_pyx
Scanning dependencies of target _parquet
[ 88%] Building CXX object CMakeFiles/_parquet.dir/_parquet.cpp.o
[100%] Linking CXX shared module release/_parquet.cpython-37m-x86_64-linux-gnu.so
[100%] Built target _parquet
-- Finished cmake --build for pyarrow
Bundling includes: release/include
release/gandiva.cpython-37m-x86_64-linux-gnu.so
Cython module gandiva failure permitted
Moving generated C++ source lib.cpp to build path /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/lib.linux-x86_64-3.7/pyarrow/lib.cpp
Moving built C-extension release/lib.cpython-37m-x86_64-linux-gnu.so to build path /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/lib.linux-x86_64-3.7/pyarrow/lib.cpython-37m-x86_64-linux-gnu.so
Moving generated C++ source _csv.cpp to build path /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/lib.linux-x86_64-3.7/pyarrow/_csv.cpp
Moving built C-extension release/_csv.cpython-37m-x86_64-linux-gnu.so to build path /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/lib.linux-x86_64-3.7/pyarrow/_csv.cpython-37m-x86_64-linux-gnu.so
release/_cuda.cpython-37m-x86_64-linux-gnu.so
Cython module _cuda failure permitted
Moving generated C++ source _parquet.cpp to build path /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/lib.linux-x86_64-3.7/pyarrow/_parquet.cpp
Moving built C-extension release/_parquet.cpython-37m-x86_64-linux-gnu.so to build path /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/lib.linux-x86_64-3.7/pyarrow/_parquet.cpython-37m-x86_64-linux-gnu.so
release/_orc.cpython-37m-x86_64-linux-gnu.so
Cython module _orc failure permitted
release/_plasma.cpython-37m-x86_64-linux-gnu.so
Cython module _plasma failure permitted
running bdist_wheel
running build
running build_py
copying pyarrow/orc.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/compat.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/benchmark.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/parquet.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/ipc.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/util.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/filesystem.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/__init__.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/plasma.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/types.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/cuda.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/feather.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/pandas_compat.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/csv.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/jvm.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/hdfs.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/serialization.py -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_generated_version.py -> build/lib.linux-x86_64-3.7/pyarrow
creating build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_tensor.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_ipc.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_parquet.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/conftest.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_convert_builtin.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_misc.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_gandiva.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/strategies.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/util.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_orc.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_table.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_array.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_deprecations.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_convert_pandas.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/__init__.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_io.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_cuda_numba_interop.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_schema.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_jvm.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_plasma_tf_op.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/pandas_examples.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_cython.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_builder.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_cuda.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_feather.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_memory.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_serialization.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_hdfs.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/deserialize_buffer.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_csv.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_plasma.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_scalars.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
copying pyarrow/tests/test_types.py -> build/lib.linux-x86_64-3.7/pyarrow/tests
running egg_info
creating pyarrow.egg-info
writing pyarrow.egg-info/PKG-INFO
writing dependency_links to pyarrow.egg-info/dependency_links.txt
writing entry points to pyarrow.egg-info/entry_points.txt
writing requirements to pyarrow.egg-info/requires.txt
writing top-level names to pyarrow.egg-info/top_level.txt
writing manifest file 'pyarrow.egg-info/SOURCES.txt'
reading manifest file 'pyarrow.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
setup.py:425: DeprecationWarning: SO is deprecated, use EXT_SUFFIX
  suffix = sysconfig.get_config_var('SO')
warning: no previously-included files matching '*.so' found anywhere in distribution
warning: no previously-included files matching '*.pyc' found anywhere in distribution
warning: no previously-included files matching '*~' found anywhere in distribution
warning: no previously-included files matching '#*' found anywhere in distribution
warning: no previously-included files matching '.git*' found anywhere in distribution
warning: no previously-included files matching '.DS_Store' found anywhere in distribution
no previously-included directories found matching '.asv'
writing manifest file 'pyarrow.egg-info/SOURCES.txt'
copying pyarrow/__init__.pxd -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_csv.pyx -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_cuda.pxd -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_cuda.pyx -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_orc.pxd -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_orc.pyx -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_parquet.pxd -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_parquet.pyx -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/_plasma.pyx -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/array.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/benchmark.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/builder.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/error.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/feather.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/gandiva.pyx -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/io-hdfs.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/io.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/ipc.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/lib.pxd -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/lib.pyx -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/memory.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/public-api.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/scalar.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/serialization.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/table.pxi -> build/lib.linux-x86_64-3.7/pyarrow
copying pyarrow/types.pxi -> build/lib.linux-x86_64-3.7/pyarrow
creating build/lib.linux-x86_64-3.7/pyarrow/includes
copying pyarrow/includes/__init__.pxd -> build/lib.linux-x86_64-3.7/pyarrow/includes
copying pyarrow/includes/common.pxd -> build/lib.linux-x86_64-3.7/pyarrow/includes
copying pyarrow/includes/libarrow.pxd -> build/lib.linux-x86_64-3.7/pyarrow/includes
copying pyarrow/includes/libarrow_cuda.pxd -> build/lib.linux-x86_64-3.7/pyarrow/includes
copying pyarrow/includes/libgandiva.pxd -> build/lib.linux-x86_64-3.7/pyarrow/includes
creating build/lib.linux-x86_64-3.7/pyarrow/tensorflow
copying pyarrow/tensorflow/plasma_op.cc -> build/lib.linux-x86_64-3.7/pyarrow/tensorflow
copying pyarrow/tests/pyarrow_cython_example.pyx -> build/lib.linux-x86_64-3.7/pyarrow/tests
creating build/lib.linux-x86_64-3.7/pyarrow/tests/data
creating build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/README.md -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/TestOrcFile.emptyFile.jsn.gz -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/TestOrcFile.emptyFile.orc -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/TestOrcFile.test1.jsn.gz -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/TestOrcFile.test1.orc -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/TestOrcFile.testDate1900.jsn.gz -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/TestOrcFile.testDate1900.orc -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/decimal.jsn.gz -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
copying pyarrow/tests/data/orc/decimal.orc -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/orc
creating build/lib.linux-x86_64-3.7/pyarrow/tests/data/parquet
copying pyarrow/tests/data/parquet/v0.7.1.all-named-index.parquet -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/parquet
copying pyarrow/tests/data/parquet/v0.7.1.column-metadata-handling.parquet -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/parquet
copying pyarrow/tests/data/parquet/v0.7.1.parquet -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/parquet
copying pyarrow/tests/data/parquet/v0.7.1.some-named-index.parquet -> build/lib.linux-x86_64-3.7/pyarrow/tests/data/parquet
running build_ext
-- Running cmake for pyarrow
cmake -DCMAKE_INSTALL_RPATH=/nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DPYTHON_EXECUTABLE=/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3.7  -DPYARROW_BUILD_PARQUET=on -DPYARROW_BOOST_USE_SHARED=on -DCMAKE_BUILD_TYPE=release /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python
-- Compiler command: env LANG=C /nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/g++ -v
-- Compiler version: Using built-in specs.
COLLECT_GCC=/nix/store/d4n93jn9fdq8fkmkm1q8f32lfagvibjk-gcc-7.4.0/bin/g++
COLLECT_LTO_WRAPPER=/nix/store/d4n93jn9fdq8fkmkm1q8f32lfagvibjk-gcc-7.4.0/libexec/gcc/x86_64-unknown-linux-gnu/7.4.0/lto-wrapper
Target: x86_64-unknown-linux-gnu
Configured with:
Thread model: posix
gcc version 7.4.0 (GCC)

-- Compiler id: GNU
Selected compiler gcc 7.4.0
Using optional gold linker (version 1.16)
Configured for RELEASE build (set with cmake -DCMAKE_BUILD_TYPE={release,debug,...})
-- Build Type: RELEASE
-- Build output directory: /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/temp.linux-x86_64-3.7/release
-- Searching for Python libs in /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib64;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/python3.7/config-3.7m-x86_64-linux-gnu
-- Looking for python3.7m
-- Found Python lib /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/libpython3.7m.so
-- Searching for Python libs in /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib64;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib;/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/python3.7/config-3.7m-x86_64-linux-gnu
-- Looking for python3.7m
-- Found Python lib /nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/libpython3.7m.so
-- Found the Arrow core library: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow.so
-- Found the Arrow Python library: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow_python.so
Added shared library dependency arrow_shared: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow.so
Added shared library dependency arrow_python_shared: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libarrow_python.so
-- Found the Parquet library: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libparquet.so
Added shared library dependency parquet_shared: /nix/store/9nrp1f9ab8f8mb1yf1q0k5pdg8ywkr2m-arrow-cpp-0.12.0/lib/libparquet.so
-- Configuring done
-- Generating done
-- Build files have been written to: /opt/revr/tmp/nix-build-python3.7-pyarrow-0.12.0.drv-0/apache-arrow-0.12.0/python/build/temp.linux-x86_64-3.7
-- Finished cmake for pyarrow
-- Running cmake --build for pyarrow
cmake --build . --config release --
[ 11%] Compiling Cython CXX source for lib...
[ 11%] Built target lib_pyx
Scanning dependencies of target lib
[ 22%] Building CXX object CMakeFiles/lib.dir/lib.cpp.o
[ 33%] Linking CXX shared module release/lib.cpython-37m-x86_64-linux-gnu.so
[ 33%] Built target lib
[ 44%] Compiling Cython CXX source for _csv...
[ 44%] Built target _csv_pyx
Scanning dependencies of target _csv
[ 55%] Building CXX object CMakeFiles/_csv.dir/_csv.cpp.o
[ 66%] Linking CXX shared module release/_csv.cpython-37m-x86_64-linux-gnu.so
[ 66%] Built target _csv
[ 77%] Compiling Cython CXX source for _parquet...
[ 77%] Built target _parquet_pyx
Scanning dependencies of target _parquet
[ 88%] Building CXX object CMakeFiles/_parquet.dir/_parquet.cpp.o
[100%] Linking CXX shared module release/_parquet.cpython-37m-x86_64-linux-gnu.so
[100%] Built target _parquet
-- Finished cmake --build for pyarrow
Bundling includes: release/include
error: [Errno 13] Permission denied: 'allocator.h'
builder for '/nix/store/mvb29j4y0gf64iplfr0yqsb4ab40jy45-python3.7-pyarrow-0.12.0.drv' failed with exit code 1
error: build of '/nix/store/mvb29j4y0gf64iplfr0yqsb4ab40jy45-python3.7-pyarrow-0.12.0.drv' failed
```
