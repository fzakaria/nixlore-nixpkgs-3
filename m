From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 01 May 2020 02:05:55 +0000
Message-ID: <75827.c622213293@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-622213293
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I'll update this comment for build updates / retries with GrahamcOfBorg and will bump the PR when it's ready for review._

@ GrahamcOfBorg build python37Packages.pytorch
@ GrahamcOfBorg build python38Packages.pytorch

---

Laptop builds fine with the vanilla derivation. For mkl, I'm using this little helper script:
```nix
# in test.nix
with (import ./.  {
  config.allowUnfree = true;
  overlays = [(self: super: {
    blas = super.blas.override {
      blasProvider = super.mkl;
    };
  })];
});

mkShell {
  buildInputs = [(python37.withPackages (ps: with ps; [ pytorch ]))];
}
```
Is this the correct way to do this, @bhipple? Unfortunately, CMake doesn't seem to be finding MKL. Everything looks fine, mkl is in the CMake path, and I am rebased on master (c8420c5ebbd - 2h ago). The weird thing is that pytorch still finds `libblas.so`. Inspecting that path:
```
/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3/
├── lib
│   ├── libblas.so -> libblas.so.3
│   ├── libblas.so.3
│   ├── libcblas.so -> libcblas.so.3
│   ├── libcblas.so.3
│   └── libmkl_rt.so -> libblas.so.3
└── nix-support
    └── setup-hook
```
Is part of this consistency that `libblas.so` is the mkl .so? That could cause problems with how CMake is resolving mkl:

  CMake configuration logs
<pre>
❯ nix-build test.nix
these derivations will be built:
  /nix/store/1n9d0jc7zymkg8nhglbwiifr2i50g06h-python3.7-pytorch-1.4.1.drv
  /nix/store/gxdlxlvwffjsn1v0b6llayv49c0bgbc2-python3-3.7.7-env.drv
  /nix/store/lwfl1mqbdrgcmhnv50ad4zjvhpn60gsf-nix-shell.drv
building '/nix/store/1n9d0jc7zymkg8nhglbwiifr2i50g06h-python3.7-pytorch-1.4.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/46qxwrv10xb36w882vgcdpg98pwibdkf-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/version.txt
patching sources
applying patch /nix/store/8jxlsgffr6ym708n7f955ix6yj2fpikh-30332.patch
patching file aten/src/ATen/core/dispatch/DispatchTable.h
applying patch /nix/store/liwcvfbga6c767j6svjcrypxjwc42fx9-30333.patch
patching file aten/src/ATen/core/dispatch/DispatchTable.h
patching file aten/src/ATen/core/dispatch/Dispatcher.cpp
patching file aten/src/ATen/core/dispatch/Dispatcher.h
patching file aten/src/ATen/core/dispatch/OperatorEntry.cpp
patching file aten/src/ATen/core/dispatch/OperatorEntry.h
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Building wheel torch-1.4.1
-- Building version 1.4.1
cmake -GNinja -DBUILD_DOCS= -DBUILD_NAMEDTENSOR=1 -DBUILD_PYTHON=True -DBUILD_TEST=True -DCMAKE_BUILD_TYPE=Release -DCMAKE_INCLUDE_PATH=/nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev/include:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/include:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev/include:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/include:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/include -DCMAKE_INSTALL_PREFIX=/build/source/torch -DCMAKE_LIBRARY_PATH=/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3/lib:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/lib:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3/lib:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/lib:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/lib -DCMAKE_PREFIX_PATH=/nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev:/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13:/nix/store/sk0fg37dhmv3f6a7b6flc3vj6kzgxx4i-python3.7-cffi-1.14.0-dev:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3:/nix/store/616wv2cx19id1vlmyqgafsxdghl60z3l-python3.7-pycparser-2.19:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/n88bdh9b8zw55j7mgb6rm8q0vbcp1c8y-python3.7-cffi-1.14.0:/nix/store/bld2ai3z7nh3y4rrfiw9q9h5g0yibvdy-python3.7-click-7.1.1:/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1:/nix/store/1adrbrb250ymy1x5g65n40r45ny71958-python3.7-PyYAML-5.2:/nix/store/8s323bcf2837ix4yhkc428h1ypw9asl5-python3.7-Pillow-6.2.1:/nix/store/c75b1v488pcffwfc22w0cxq0n4881gzv-python3.7-olefile-0.46:/nix/store/36id84qj9lxnckdp744y2fina6ghj6rj-python3.7-six-1.14.0:/nix/store/1gic78yg2m3yzp53lw6q44cmp0d65mdx-python3.7-future-0.18.2:/nix/store/v6v67pk3qr8b08h5f4cczwllbrcpsaiq-python3.7-tensorflow-tensorboard-1.15.0:/nix/store/0xsqp8phnmvc3b6f540l07jm5lif5v2c-python3.7-Werkzeug-0.16.1:/nix/store/1khxfaksshjp393r4x7ccjvk10d37mg6-python3.7-itsdangerous-1.1.0:/nix/store/27wihg5l462cazfrh4b9ph8mf45s6ya4-python3.7-protobuf-3.8.0:/nix/store/yd4aggzf9yyvrbvyx90pbbb2zf2hy6sp-python3.7-google-apputils-0.4.2:/nix/store/p5cy37x15xxhpk50wh16a54i2c3zyfja-python3.7-pytz-2019.3:/nix/store/3i9wd184g0r5al2s2zf4jf17akpp9vwh-python3.7-python-gflags-3.1.2:/nix/store/vds2vrmxwin9dx4xn1hgv2b9v8fb2dgn-python3.7-python-dateutil-2.8.1:/nix/store/5spl4xmmbxqs9bvdqw8crnn7iy31bj04-python3.7-setuptools_scm-3.4.3:/nix/store/2yckr4j5v7hx3mznv5ya97mvmf7v0bs0-python3.7-mox-0.5.3:/nix/store/3hh65994764jmq4j86m7lwlxh5lh284b-python3.7-Markdown-3.1.1:/nix/store/wqrpi0di1jb17gmzim8j58rznz4v6wqf-python3.7-setuptools-45.2.0:/nix/store/b5wbvizpg7lq144swm47561az14rzqhz-python3.7-grpcio-1.28.1:/nix/store/j8jkl36myjbclr6y1zaj5jql9d307abl-python3.7-absl-py-0.9.0:/nix/store/dagvc52hnmmfan7lrhs4pxy9jkw9yjqv-python3.7-wheel-0.33.6 -DNUMPY_INCLUDE_DIR=/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1/lib/python3.7/site-packages/numpy/core/include -DPYTHON_EXECUTABLE=/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/bin/python3.7 -DPYTHON_INCLUDE_DIR=/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/include/python3.7m -DPYTHON_LIBRARY=/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/lib/libpython3.7m.so.1.0 -DTORCH_BUILD_VERSION=1.4.1 -DUSE_MKLDNN=1 -DUSE_NUMPY=True -DUSE_SYSTEM_NCCL=1 /build/source
-- The CXX compiler identification is GNU 9.3.0
-- The C compiler identification is GNU 9.3.0
-- Check for working CXX compiler: /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++
-- Check for working CXX compiler: /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++ - works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Check for working C compiler: /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/gcc
-- Check for working C compiler: /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/gcc - works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Not forcing any particular BLAS to be found
-- Performing Test COMPILER_WORKS
-- Performing Test COMPILER_WORKS - Success
-- Performing Test SUPPORT_GLIBCXX_USE_C99
-- Performing Test SUPPORT_GLIBCXX_USE_C99 - Success
-- Performing Test CAFFE2_EXCEPTION_PTR_SUPPORTED
-- Performing Test CAFFE2_EXCEPTION_PTR_SUPPORTED - Success
-- std::exception_ptr is supported.
-- Performing Test CAFFE2_IS_NUMA_AVAILABLE
-- Performing Test CAFFE2_IS_NUMA_AVAILABLE - Success
-- NUMA is available
-- Performing Test CAFFE2_NEED_TO_TURN_OFF_DEPRECATION_WARNING
-- Performing Test CAFFE2_NEED_TO_TURN_OFF_DEPRECATION_WARNING - Failed
-- Turning off deprecation warning due to glog.
-- Performing Test CAFFE2_COMPILER_SUPPORTS_AVX2_EXTENSIONS
-- Performing Test CAFFE2_COMPILER_SUPPORTS_AVX2_EXTENSIONS - Success
-- Current compiler supports avx2 extension. Will build perfkernels.
-- Performing Test CAFFE2_COMPILER_SUPPORTS_AVX512_EXTENSIONS
-- Performing Test CAFFE2_COMPILER_SUPPORTS_AVX512_EXTENSIONS - Success
-- Current compiler supports avx512f extension. Will build fbgemm.
-- Performing Test COMPILER_SUPPORTS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_SUPPORTS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_SUPPORTS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_SUPPORTS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_SUPPORTS_RDYNAMIC
-- Performing Test COMPILER_SUPPORTS_RDYNAMIC - Success
-- Building using own protobuf under third_party per request.
-- Use custom protobuf build.
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Caffe2 protobuf include directory: $<BUILD_INTERFACE:/build/source/third_party/protobuf/src>$<INSTALL_INTERFACE:include>
-- Trying to find preferred BLAS backend of choice: MKL
-- MKL_THREADING = OMP
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of void*
-- Check size of void* - done
-- MKL_THREADING = OMP
CMake Warning at cmake/Dependencies.cmake:141 (message):
  MKL could not be found.  Defaulting to Eigen
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

CMake Warning at cmake/Dependencies.cmake:160 (message):
  Preferred BLAS (MKL) cannot be found, now searching for a general BLAS
  library
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

-- MKL_THREADING = OMP
-- Checking for [mkl_intel_lp64 - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel_lp64 - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_intel - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf_lp64 - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_gf - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel_lp64 - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_intel - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf_lp64 - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_gf - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel_lp64 - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_intel - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf_lp64 - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_gf - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_sequential - mkl_core - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_sequential - mkl_core - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_sequential - mkl_core - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_sequential - mkl_core - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_core - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_core - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_core - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_core - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl - guide - pthread - m]
--   Library mkl: not found
-- MKL library not found
-- Checking for [Accelerate]
--   Library Accelerate: BLAS_Accelerate_LIBRARY-NOTFOUND
-- Checking for [vecLib]
--   Library vecLib: BLAS_vecLib_LIBRARY-NOTFOUND
-- Checking for [openblas]
--   Library openblas: BLAS_openblas_LIBRARY-NOTFOUND
-- Checking for [openblas - pthread]
--   Library openblas: BLAS_openblas_LIBRARY-NOTFOUND
-- Checking for [goto2 - gfortran]
--   Library goto2: BLAS_goto2_LIBRARY-NOTFOUND
-- Checking for [goto2 - gfortran - pthread]
--   Library goto2: BLAS_goto2_LIBRARY-NOTFOUND
-- Checking for [acml - gfortran]
--   Library acml: BLAS_acml_LIBRARY-NOTFOUND
-- Checking for [blis]
--   Library blis: BLAS_blis_LIBRARY-NOTFOUND
-- Checking for [ptf77blas - atlas - gfortran]
--   Library ptf77blas: BLAS_ptf77blas_LIBRARY-NOTFOUND
-- Checking for [blas]
--   Library blas: /nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3/lib/libblas.so
-- Looking for sgemm_
-- Looking for sgemm_ - found
-- Performing Test BLAS_F2C_DOUBLE_WORKS
-- Performing Test BLAS_F2C_DOUBLE_WORKS - Failed
-- Performing Test BLAS_F2C_FLOAT_WORKS
-- Performing Test BLAS_F2C_FLOAT_WORKS - Success
-- Performing Test BLAS_USE_CBLAS_DOT
-- Performing Test BLAS_USE_CBLAS_DOT - Success
-- Found a library with BLAS API (generic).
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/gcc
-- Check if compiler accepts -pthread
-- Check if compiler accepts -pthread - yes
-- Brace yourself, we are building NNPACK
-- Performing Test NNPACK_ARCH_IS_X86_32
-- Performing Test NNPACK_ARCH_IS_X86_32 - Failed
-- Found PythonInterp: /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/bin/python3.7 (found version "3.7.7")
-- NNPACK backend is x86-64
-- Failed to find LLVM FileCheck
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- git Version: v0.0.0
-- Version: 0.0.0
-- Performing Test HAVE_CXX_FLAG_STD_CXX11
-- Performing Test HAVE_CXX_FLAG_STD_CXX11 - Success
-- Performing Test HAVE_CXX_FLAG_WALL
-- Performing Test HAVE_CXX_FLAG_WALL - Success
-- Performing Test HAVE_CXX_FLAG_WEXTRA
-- Performing Test HAVE_CXX_FLAG_WEXTRA - Success
-- Performing Test HAVE_CXX_FLAG_WSHADOW
-- Performing Test HAVE_CXX_FLAG_WSHADOW - Success
-- Performing Test HAVE_CXX_FLAG_WERROR
-- Performing Test HAVE_CXX_FLAG_WERROR - Success
-- Performing Test HAVE_CXX_FLAG_PEDANTIC
-- Performing Test HAVE_CXX_FLAG_PEDANTIC - Success
-- Performing Test HAVE_CXX_FLAG_PEDANTIC_ERRORS
-- Performing Test HAVE_CXX_FLAG_PEDANTIC_ERRORS - Success
-- Performing Test HAVE_CXX_FLAG_WSHORTEN_64_TO_32
-- Performing Test HAVE_CXX_FLAG_WSHORTEN_64_TO_32 - Failed
-- Performing Test HAVE_CXX_FLAG_WFLOAT_EQUAL
-- Performing Test HAVE_CXX_FLAG_WFLOAT_EQUAL - Success
-- Performing Test HAVE_CXX_FLAG_FSTRICT_ALIASING
-- Performing Test HAVE_CXX_FLAG_FSTRICT_ALIASING - Success
-- Performing Test HAVE_CXX_FLAG_WNO_DEPRECATED_DECLARATIONS
-- Performing Test HAVE_CXX_FLAG_WNO_DEPRECATED_DECLARATIONS - Success
-- Performing Test HAVE_CXX_FLAG_WSTRICT_ALIASING
-- Performing Test HAVE_CXX_FLAG_WSTRICT_ALIASING - Success
-- Performing Test HAVE_CXX_FLAG_WD654
-- Performing Test HAVE_CXX_FLAG_WD654 - Failed
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY - Failed
-- Performing Test HAVE_CXX_FLAG_COVERAGE
-- Performing Test HAVE_CXX_FLAG_COVERAGE - Success
-- Performing Test HAVE_STD_REGEX
-- Performing Test HAVE_STD_REGEX
-- Performing Test HAVE_STD_REGEX -- success
-- Performing Test HAVE_GNU_POSIX_REGEX
-- Performing Test HAVE_GNU_POSIX_REGEX
-- Performing Test HAVE_GNU_POSIX_REGEX -- failed to compile
-- Performing Test HAVE_POSIX_REGEX
-- Performing Test HAVE_POSIX_REGEX
-- Performing Test HAVE_POSIX_REGEX -- success
-- Performing Test HAVE_STEADY_CLOCK
-- Performing Test HAVE_STEADY_CLOCK
-- Performing Test HAVE_STEADY_CLOCK -- success
-- Performing Test COMPILER_SUPPORTS_AVX512
-- Performing Test COMPILER_SUPPORTS_AVX512 - Success
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_C)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/fbgemm/CMakeLists.txt:68 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenMP_C: -fopenmp (found version "4.5")
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_CXX)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/fbgemm/CMakeLists.txt:68 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
-- Performing Test __CxxFlag__fmerge_all_constants
-- Performing Test __CxxFlag__fmerge_all_constants - Success
** AsmJit Summary **
   ASMJIT_DIR=/build/source/third_party/fbgemm/third_party/asmjit
   ASMJIT_TEST=FALSE
   ASMJIT_TARGET_TYPE=STATIC
   ASMJIT_DEPS=pthread;rt
   ASMJIT_LIBS=asmjit;pthread;rt
   ASMJIT_CFLAGS=-DASMJIT_STATIC
   ASMJIT_PRIVATE_CFLAGS=-Wall;-Wextra;-fno-math-errno;-fno-threadsafe-statics;-DASMJIT_STATIC
   ASMJIT_PRIVATE_CFLAGS_DBG=
   ASMJIT_PRIVATE_CFLAGS_REL=-O2;-fmerge-all-constants
-- Found Numa: /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/include
-- Found Numa  (include: /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/include, library: /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/lib/libnuma.so)
-- Using third party subdirectory Eigen.
Python 3.7.7
-- Found PythonInterp: /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/bin/python3.7 (found suitable version "3.7.7", minimum required is "2.7")
-- Found PythonLibs: /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/lib/libpython3.7m.so.1.0 (found suitable version "3.7.7", minimum required is "2.7")
-- Could NOT find pybind11 (missing: pybind11_DIR)
-- Could NOT find pybind11 (missing: pybind11_INCLUDE_DIR)
-- Using third_party/pybind11.
-- pybind11 include dirs: /build/source/cmake/../third_party/pybind11/include
-- Could NOT find MPI_C (missing: MPI_C_LIB_NAMES MPI_C_HEADER_DIR MPI_C_WORKS)
-- Could NOT find MPI_CXX (missing: MPI_CXX_LIB_NAMES MPI_CXX_HEADER_DIR MPI_CXX_WORKS)
-- Could NOT find MPI (missing: MPI_C_FOUND MPI_CXX_FOUND)
    Reason given by package: MPI component 'Fortran' was requested, but language Fortran is not enabled.

CMake Warning at cmake/Dependencies.cmake:838 (message):
  Not compiling with MPI.  Suppress this warning with -DUSE_MPI=OFF
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_C)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  cmake/Dependencies.cmake:867 (FIND_PACKAGE)
  CMakeLists.txt:380 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_CXX)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  cmake/Dependencies.cmake:867 (FIND_PACKAGE)
  CMakeLists.txt:380 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Adding OpenMP CXX_FLAGS: -fopenmp
-- Will link against OpenMP libraries: /nix/store/n587ax9k9rc5cxm66aiibsss60pqk6b4-gcc-9.3.0-lib/lib/libgomp.so;/nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libpthread.so
CUDA_TOOLKIT_ROOT_DIR not found or specified
-- Could NOT find CUDA (missing: CUDA_TOOLKIT_ROOT_DIR CUDA_NVCC_EXECUTABLE CUDA_INCLUDE_DIRS CUDA_CUDART_LIBRARY)
CMake Warning at cmake/public/cuda.cmake:31 (message):
  Caffe2: CUDA cannot be found.  Depending on whether you are building Caffe2
  or a Caffe2 dependent library, the next warning / error will give you more
  info.
Call Stack (most recent call first):
  cmake/Dependencies.cmake:903 (include)
  CMakeLists.txt:380 (include)

CMake Warning at cmake/Dependencies.cmake:926 (message):
  Not compiling with CUDA.  Suppress this warning with -DUSE_CUDA=OFF.
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

CMake Warning at cmake/Dependencies.cmake:1012 (message):
  Not using CUDA/ROCM, so disabling USE_NCCL.  Suppress this warning with
  -DUSE_NCCL=OFF.
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

CMake Warning (dev) at third_party/gloo/CMakeLists.txt:21 (option):
  Policy CMP0077 is not set: option() honors normal variables.  Run "cmake
  --help-policy CMP0077" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

  For compatibility with older versions of CMake, option is clearing the
  normal variable 'BUILD_BENCHMARK'.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning at cmake/Dependencies.cmake:1105 (message):
  Metal is only used in ios builds.
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

Generated: /build/source/build/third_party/onnx/onnx/onnx_onnx_torch-ml.proto
Generated: /build/source/build/third_party/onnx/onnx/onnx-operators_onnx_torch-ml.proto
--
-- ******** Summary ********
--   CMake version         : 3.17.0
--   CMake command         : /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/bin/cmake
--   System                : Linux
--   C++ compiler          : /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++
--   C++ compiler version  : 9.3.0
--   CXX flags             :  -Wno-deprecated -fvisibility-inlines-hidden -fopenmp -Wnon-virtual-dtor
--   Build type            : Release
--   Compile definitions   : ONNX_ML=1
--   CMAKE_PREFIX_PATH     : /nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev:/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13:/nix/store/sk0fg37dhmv3f6a7b6flc3vj6kzgxx4i-python3.7-cffi-1.14.0-dev:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3:/nix/store/616wv2cx19id1vlmyqgafsxdghl60z3l-python3.7-pycparser-2.19:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/n88bdh9b8zw55j7mgb6rm8q0vbcp1c8y-python3.7-cffi-1.14.0:/nix/store/bld2ai3z7nh3y4rrfiw9q9h5g0yibvdy-python3.7-click-7.1.1:/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1:/nix/store/1adrbrb250ymy1x5g65n40r45ny71958-python3.7-PyYAML-5.2:/nix/store/8s323bcf2837ix4yhkc428h1ypw9asl5-python3.7-Pillow-6.2.1:/nix/store/c75b1v488pcffwfc22w0cxq0n4881gzv-python3.7-olefile-0.46:/nix/store/36id84qj9lxnckdp744y2fina6ghj6rj-python3.7-six-1.14.0:/nix/store/1gic78yg2m3yzp53lw6q44cmp0d65mdx-python3.7-future-0.18.2:/nix/store/v6v67pk3qr8b08h5f4cczwllbrcpsaiq-python3.7-tensorflow-tensorboard-1.15.0:/nix/store/0xsqp8phnmvc3b6f540l07jm5lif5v2c-python3.7-Werkzeug-0.16.1:/nix/store/1khxfaksshjp393r4x7ccjvk10d37mg6-python3.7-itsdangerous-1.1.0:/nix/store/27wihg5l462cazfrh4b9ph8mf45s6ya4-python3.7-protobuf-3.8.0:/nix/store/yd4aggzf9yyvrbvyx90pbbb2zf2hy6sp-python3.7-google-apputils-0.4.2:/nix/store/p5cy37x15xxhpk50wh16a54i2c3zyfja-python3.7-pytz-2019.3:/nix/store/3i9wd184g0r5al2s2zf4jf17akpp9vwh-python3.7-python-gflags-3.1.2:/nix/store/vds2vrmxwin9dx4xn1hgv2b9v8fb2dgn-python3.7-python-dateutil-2.8.1:/nix/store/5spl4xmmbxqs9bvdqw8crnn7iy31bj04-python3.7-setuptools_scm-3.4.3:/nix/store/2yckr4j5v7hx3mznv5ya97mvmf7v0bs0-python3.7-mox-0.5.3:/nix/store/3hh65994764jmq4j86m7lwlxh5lh284b-python3.7-Markdown-3.1.1:/nix/store/wqrpi0di1jb17gmzim8j58rznz4v6wqf-python3.7-setuptools-45.2.0:/nix/store/b5wbvizpg7lq144swm47561az14rzqhz-python3.7-grpcio-1.28.1:/nix/store/j8jkl36myjbclr6y1zaj5jql9d307abl-python3.7-absl-py-0.9.0:/nix/store/dagvc52hnmmfan7lrhs4pxy9jkw9yjqv-python3.7-wheel-0.33.6
--   CMAKE_INSTALL_PREFIX  : /build/source/torch
--   CMAKE_MODULE_PATH     : /build/source/cmake/Modules;/build/source/cmake/public/../Modules_CUDA_fix
--
--   ONNX version          : 1.6.0
--   ONNX NAMESPACE        : onnx_torch
--   ONNX_BUILD_TESTS      : OFF
--   ONNX_BUILD_BENCHMARKS : OFF
--   ONNX_USE_LITE_PROTO   : OFF
--   ONNXIFI_DUMMY_BACKEND : OFF
--   ONNXIFI_ENABLE_EXT    : OFF
--
--   Protobuf compiler     :
--   Protobuf includes     :
--   Protobuf libraries    :
--   BUILD_ONNX_PYTHON     : OFF
--
-- ******** Summary ********
--   CMake version         : 3.17.0
--   CMake command         : /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/bin/cmake
--   System                : Linux
--   C++ compiler          : /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++
--   C++ compiler version  : 9.3.0
--   CXX flags             :  -Wno-deprecated -fvisibility-inlines-hidden -fopenmp -Wnon-virtual-dtor
--   Build type            : Release
--   Compile definitions   : ONNX_ML=1
--   CMAKE_PREFIX_PATH     : /nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev:/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13:/nix/store/sk0fg37dhmv3f6a7b6flc3vj6kzgxx4i-python3.7-cffi-1.14.0-dev:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3:/nix/store/616wv2cx19id1vlmyqgafsxdghl60z3l-python3.7-pycparser-2.19:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/n88bdh9b8zw55j7mgb6rm8q0vbcp1c8y-python3.7-cffi-1.14.0:/nix/store/bld2ai3z7nh3y4rrfiw9q9h5g0yibvdy-python3.7-click-7.1.1:/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1:/nix/store/1adrbrb250ymy1x5g65n40r45ny71958-python3.7-PyYAML-5.2:/nix/store/8s323bcf2837ix4yhkc428h1ypw9asl5-python3.7-Pillow-6.2.1:/nix/store/c75b1v488pcffwfc22w0cxq0n4881gzv-python3.7-olefile-0.46:/nix/store/36id84qj9lxnckdp744y2fina6ghj6rj-python3.7-six-1.14.0:/nix/store/1gic78yg2m3yzp53lw6q44cmp0d65mdx-python3.7-future-0.18.2:/nix/store/v6v67pk3qr8b08h5f4cczwllbrcpsaiq-python3.7-tensorflow-tensorboard-1.15.0:/nix/store/0xsqp8phnmvc3b6f540l07jm5lif5v2c-python3.7-Werkzeug-0.16.1:/nix/store/1khxfaksshjp393r4x7ccjvk10d37mg6-python3.7-itsdangerous-1.1.0:/nix/store/27wihg5l462cazfrh4b9ph8mf45s6ya4-python3.7-protobuf-3.8.0:/nix/store/yd4aggzf9yyvrbvyx90pbbb2zf2hy6sp-python3.7-google-apputils-0.4.2:/nix/store/p5cy37x15xxhpk50wh16a54i2c3zyfja-python3.7-pytz-2019.3:/nix/store/3i9wd184g0r5al2s2zf4jf17akpp9vwh-python3.7-python-gflags-3.1.2:/nix/store/vds2vrmxwin9dx4xn1hgv2b9v8fb2dgn-python3.7-python-dateutil-2.8.1:/nix/store/5spl4xmmbxqs9bvdqw8crnn7iy31bj04-python3.7-setuptools_scm-3.4.3:/nix/store/2yckr4j5v7hx3mznv5ya97mvmf7v0bs0-python3.7-mox-0.5.3:/nix/store/3hh65994764jmq4j86m7lwlxh5lh284b-python3.7-Markdown-3.1.1:/nix/store/wqrpi0di1jb17gmzim8j58rznz4v6wqf-python3.7-setuptools-45.2.0:/nix/store/b5wbvizpg7lq144swm47561az14rzqhz-python3.7-grpcio-1.28.1:/nix/store/j8jkl36myjbclr6y1zaj5jql9d307abl-python3.7-absl-py-0.9.0:/nix/store/dagvc52hnmmfan7lrhs4pxy9jkw9yjqv-python3.7-wheel-0.33.6
--   CMAKE_INSTALL_PREFIX  : /build/source/torch
--   CMAKE_MODULE_PATH     : /build/source/cmake/Modules;/build/source/cmake/public/../Modules_CUDA_fix
--
--   ONNX version          : 1.4.1
--   ONNX NAMESPACE        : onnx_torch
--   ONNX_BUILD_TESTS      : OFF
--   ONNX_BUILD_BENCHMARKS : OFF
--   ONNX_USE_LITE_PROTO   : OFF
--   ONNXIFI_DUMMY_BACKEND : OFF
--
--   Protobuf compiler     :
--   Protobuf includes     :
--   Protobuf libraries    :
--   BUILD_ONNX_PYTHON     : OFF
-- Could not find CUDA with FP16 support, compiling without torch.CudaHalfTensor
-- Removing -DNDEBUG from compile flags
-- MAGMA not found. Compiling without MAGMA support
-- Could not find hardware support for NEON on this machine.
-- No OMAP3 processor on this machine.
-- No OMAP4 processor on this machine.
-- Looking for cpuid.h
-- Looking for cpuid.h - found
-- Performing Test HAVE_GCC_GET_CPUID
-- Performing Test HAVE_GCC_GET_CPUID - Success
-- Performing Test NO_GCC_EBX_FPIC_BUG
-- Performing Test NO_GCC_EBX_FPIC_BUG - Success
-- Performing Test C_HAS_AVX_1
-- Performing Test C_HAS_AVX_1 - Failed
-- Performing Test C_HAS_AVX_2
-- Performing Test C_HAS_AVX_2 - Success
-- Performing Test C_HAS_AVX2_1
-- Performing Test C_HAS_AVX2_1 - Failed
-- Performing Test C_HAS_AVX2_2
-- Performing Test C_HAS_AVX2_2 - Success
-- Performing Test CXX_HAS_AVX_1
-- Performing Test CXX_HAS_AVX_1 - Failed
-- Performing Test CXX_HAS_AVX_2
-- Performing Test CXX_HAS_AVX_2 - Success
-- Performing Test CXX_HAS_AVX2_1
-- Performing Test CXX_HAS_AVX2_1 - Failed
-- Performing Test CXX_HAS_AVX2_2
-- Performing Test CXX_HAS_AVX2_2 - Success
-- AVX compiler support found
-- AVX2 compiler support found
-- Cannot find a library with LAPACK API. Not using LAPACK.
disabling CUDA because NOT USE_CUDA is set
-- USE_CUDNN is set to 0. Compiling without cuDNN support
disabling ROCM because NOT USE_ROCM is set
-- MIOpen not found. Compiling without MIOpen support
-- MKLDNN_THREADING = OMP:COMP
CMake Warning (dev) at third_party/ideep/mkl-dnn/cmake/options.cmake:33 (option):
  Policy CMP0077 is not set: option() honors normal variables.  Run "cmake
  --help-policy CMP0077" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

  For compatibility with older versions of CMake, option is clearing the
  normal variable 'MKLDNN_ENABLE_CONCURRENT_EXEC'.
Call Stack (most recent call first):
  third_party/ideep/mkl-dnn/cmake/utils.cmake:24 (include)
  third_party/ideep/mkl-dnn/CMakeLists.txt:74 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_C)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/ideep/mkl-dnn/cmake/OpenMP.cmake:95 (find_package)
  third_party/ideep/mkl-dnn/CMakeLists.txt:76 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenMP_C: -fopenmp
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_CXX)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/ideep/mkl-dnn/cmake/OpenMP.cmake:95 (find_package)
  third_party/ideep/mkl-dnn/CMakeLists.txt:76 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenMP_CXX: -fopenmp
-- Found OpenMP: TRUE
-- OpenMP lib: provided by compiler
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
-- VTune profiling environment is unset
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Found MKL-DNN: TRUE
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Looking for mmap
-- Looking for mmap - found
-- Looking for shm_open
-- Looking for shm_open - found
-- Looking for shm_unlink
-- Looking for shm_unlink - found
-- Looking for malloc_usable_size
-- Looking for malloc_usable_size - found
-- Performing Test C_HAS_THREAD
-- Performing Test C_HAS_THREAD - Success
-- GCC 9.3.0: Adding gcc and gcc_s libs to link line
-- NUMA paths:
-- /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/include
-- /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/lib/libnuma.so
-- Performing Test COMPILER_SUPPORTS_NO_AVX256_SPLIT
-- Performing Test COMPILER_SUPPORTS_NO_AVX256_SPLIT - Success
disabling CUDA because USE_CUDA is set false
CMake Deprecation Warning at third_party/sleef/CMakeLists.txt:20 (cmake_policy):
  The OLD behavior for policy CMP0066 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

-- Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY OPENSSL_INCLUDE_DIR)
-- Check size of long double
-- Check size of long double - done
-- Performing Test COMPILER_SUPPORTS_LONG_DOUBLE
-- Performing Test COMPILER_SUPPORTS_LONG_DOUBLE - Success
-- Performing Test COMPILER_SUPPORTS_FLOAT128
-- Performing Test COMPILER_SUPPORTS_FLOAT128 - Success
-- Performing Test COMPILER_SUPPORTS_SSE2
-- Performing Test COMPILER_SUPPORTS_SSE2 - Success
-- Performing Test COMPILER_SUPPORTS_SSE4
-- Performing Test COMPILER_SUPPORTS_SSE4 - Success
-- Performing Test COMPILER_SUPPORTS_AVX
-- Performing Test COMPILER_SUPPORTS_AVX - Success
-- Performing Test COMPILER_SUPPORTS_FMA4
-- Performing Test COMPILER_SUPPORTS_FMA4 - Success
-- Performing Test COMPILER_SUPPORTS_AVX2
-- Performing Test COMPILER_SUPPORTS_AVX2 - Success
-- Performing Test COMPILER_SUPPORTS_AVX512F
-- Performing Test COMPILER_SUPPORTS_AVX512F - Success
-- Performing Test COMPILER_SUPPORTS_OPENMP
-- Performing Test COMPILER_SUPPORTS_OPENMP - Success
-- Performing Test COMPILER_SUPPORTS_WEAK_ALIASES
-- Performing Test COMPILER_SUPPORTS_WEAK_ALIASES - Success
-- Performing Test COMPILER_SUPPORTS_BUILTIN_MATH
-- Performing Test COMPILER_SUPPORTS_BUILTIN_MATH - Success
-- Performing Test COMPILER_SUPPORTS_SYS_GETRANDOM
-- Performing Test COMPILER_SUPPORTS_SYS_GETRANDOM - Success
-- Configuring build for SLEEF-v3.4.0
   Target system: Linux-5.3.0-46-generic
   Target processor: x86_64
   Host system: Linux-5.3.0-46-generic
   Host processor: x86_64
   Detected C compiler: GNU @ /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/gcc
-- Using option `-Wall -Wno-unused -Wno-attributes -Wno-unused-result -Wno-psabi -ffp-contract=off -fno-math-errno -fno-trapping-math` to compile libsleef
-- Building shared libs : OFF
-- MPFR : LIB_MPFR-NOTFOUND
-- GMP : LIBGMP-NOTFOUND
-- RT : /nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/librt.so
-- FFTW3 : LIBFFTW3-NOTFOUND
-- OPENSSL :
-- SDE : SDE_COMMAND-NOTFOUND
-- RUNNING_ON_TRAVIS : 0
-- COMPILER_SUPPORTS_OPENMP : 1
AT_INSTALL_INCLUDE_DIR include/ATen/core
core header install: /build/source/build/aten/src/ATen/core/TensorBody.h
core header install: /build/source/build/aten/src/ATen/core/TensorMethods.h
-- NCCL operators skipped due to no CUDA support
-- Including IDEEP operators
-- Excluding image processing operators due to no opencv
-- Excluding video processing operators due to no opencv
-- MPI operators skipped due to no MPI support
-- Include Observer library
-- /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++ /build/source/caffe2/../torch/abi-check.cpp -o /build/source/build/abi-check
-- Determined _GLIBCXX_USE_CXX11_ABI=1
-- Building c10d without CUDA/ROCm support
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_C)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  caffe2/CMakeLists.txt:825 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_CXX)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  caffe2/CMakeLists.txt:825 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- pytorch is compiling with OpenMP.
OpenMP CXX_FLAGS: -fopenmp.
OpenMP libraries: /nix/store/n587ax9k9rc5cxm66aiibsss60pqk6b4-gcc-9.3.0-lib/lib/libgomp.so;/nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libpthread.so.
-- Caffe2 is compiling with OpenMP.
OpenMP CXX_FLAGS: -fopenmp.
OpenMP libraries: /nix/store/n587ax9k9rc5cxm66aiibsss60pqk6b4-gcc-9.3.0-lib/lib/libgomp.so;/nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libpthread.so.
-- Using ATen parallel backend: OMP
-- Using lib/python3.7/site-packages as python relative installation path
CMake Warning at CMakeLists.txt:583 (message):
  Generated cmake files are only fully tested if one builds with system glog,
  gflags, and protobuf.  Other settings may generate files that are not well
  tested.

--
-- ******** Summary ********
-- General:
--   CMake version         : 3.17.0
--   CMake command         : /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/bin/cmake
--   System                : Linux
--   C++ compiler          : /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++
--   C++ compiler id       : GNU
--   C++ compiler version  : 9.3.0
--   BLAS                  : MKL
--   CXX flags             :  -Wno-deprecated -fvisibility-inlines-hidden -fopenmp -DUSE_FBGEMM -DBUILD_NAMEDTENSOR -DUSE_QNNPACK -DUSE_PYTORCH_QNNPACK -O2 -fPIC -Wno-narrowing -Wall -Wextra -Wno-missing-field-initializers -Wno-type-limits -Wno-array-bounds -Wno-unknown-pragmas -Wno-sign-compare -Wno-unused-parameter -Wno-unused-variable -Wno-unused-function -Wno-unused-result -Wno-strict-overflow -Wno-strict-aliasing -Wno-error=deprecated-declarations -Wno-stringop-overflow -Wno-error=pedantic -Wno-error=redundant-decls -Wno-error=old-style-cast -fdiagnostics-color=always -faligned-new -Wno-unused-but-set-variable -Wno-maybe-uninitialized -fno-math-errno -fno-trapping-math -Wno-stringop-overflow
--   Build type            : Release
--   Compile definitions   : ONNX_ML=1;ONNX_NAMESPACE=onnx_torch;HAVE_MMAP=1;_FILE_OFFSET_BITS=64;HAVE_SHM_OPEN=1;HAVE_SHM_UNLINK=1;HAVE_MALLOC_USABLE_SIZE=1
--   CMAKE_PREFIX_PATH     : /nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev:/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13:/nix/store/sk0fg37dhmv3f6a7b6flc3vj6kzgxx4i-python3.7-cffi-1.14.0-dev:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3:/nix/store/616wv2cx19id1vlmyqgafsxdghl60z3l-python3.7-pycparser-2.19:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/n88bdh9b8zw55j7mgb6rm8q0vbcp1c8y-python3.7-cffi-1.14.0:/nix/store/bld2ai3z7nh3y4rrfiw9q9h5g0yibvdy-python3.7-click-7.1.1:/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1:/nix/store/1adrbrb250ymy1x5g65n40r45ny71958-python3.7-PyYAML-5.2:/nix/store/8s323bcf2837ix4yhkc428h1ypw9asl5-python3.7-Pillow-6.2.1:/nix/store/c75b1v488pcffwfc22w0cxq0n4881gzv-python3.7-olefile-0.46:/nix/store/36id84qj9lxnckdp744y2fina6ghj6rj-python3.7-six-1.14.0:/nix/store/1gic78yg2m3yzp53lw6q44cmp0d65mdx-python3.7-future-0.18.2:/nix/store/v6v67pk3qr8b08h5f4cczwllbrcpsaiq-python3.7-tensorflow-tensorboard-1.15.0:/nix/store/0xsqp8phnmvc3b6f540l07jm5lif5v2c-python3.7-Werkzeug-0.16.1:/nix/store/1khxfaksshjp393r4x7ccjvk10d37mg6-python3.7-itsdangerous-1.1.0:/nix/store/27wihg5l462cazfrh4b9ph8mf45s6ya4-python3.7-protobuf-3.8.0:/nix/store/yd4aggzf9yyvrbvyx90pbbb2zf2hy6sp-python3.7-google-apputils-0.4.2:/nix/store/p5cy37x15xxhpk50wh16a54i2c3zyfja-python3.7-pytz-2019.3:/nix/store/3i9wd184g0r5al2s2zf4jf17akpp9vwh-python3.7-python-gflags-3.1.2:/nix/store/vds2vrmxwin9dx4xn1hgv2b9v8fb2dgn-python3.7-python-dateutil-2.8.1:/nix/store/5spl4xmmbxqs9bvdqw8crnn7iy31bj04-python3.7-setuptools_scm-3.4.3:/nix/store/2yckr4j5v7hx3mznv5ya97mvmf7v0bs0-python3.7-mox-0.5.3:/nix/store/3hh65994764jmq4j86m7lwlxh5lh284b-python3.7-Markdown-3.1.1:/nix/store/wqrpi0di1jb17gmzim8j58rznz4v6wqf-python3.7-setuptools-45.2.0:/nix/store/b5wbvizpg7lq144swm47561az14rzqhz-python3.7-grpcio-1.28.1:/nix/store/j8jkl36myjbclr6y1zaj5jql9d307abl-python3.7-absl-py-0.9.0:/nix/store/dagvc52hnmmfan7lrhs4pxy9jkw9yjqv-python3.7-wheel-0.33.6
--   CMAKE_INSTALL_PREFIX  : /build/source/torch
--
--   TORCH_VERSION         : 1.4.1
--   CAFFE2_VERSION        : 1.4.1
--   BUILD_CAFFE2_MOBILE   : ON
--   USE_STATIC_DISPATCH   : OFF
--   BUILD_BINARY          : OFF
--   BUILD_CUSTOM_PROTOBUF : ON
--     Link local protobuf : ON
--   BUILD_DOCS            :
--   BUILD_PYTHON          : True
--     Python version      : 3.7.7
--     Python executable   : /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/bin/python3.7
--     Pythonlibs version  : 3.7.7
--     Python library      : /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/lib/libpython3.7m.so.1.0
--     Python includes     : /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/include/python3.7m
--     Python site-packages: lib/python3.7/site-packages
--   BUILD_CAFFE2_OPS      : ON
--   BUILD_SHARED_LIBS     : ON
--   BUILD_TEST            : True
--   BUILD_JNI             : OFF
--   INTERN_BUILD_MOBILE   :
--   USE_ASAN              : OFF
--   USE_CUDA              : OFF
--   USE_ROCM              : OFF
--   USE_EIGEN_FOR_BLAS    : ON
--   USE_FBGEMM            : ON
--   USE_FFMPEG            : OFF
--   USE_GFLAGS            : OFF
--   USE_GLOG              : OFF
--   USE_LEVELDB           : OFF
--   USE_LITE_PROTO        : OFF
--   USE_LMDB              : OFF
--   USE_METAL             : OFF
--   USE_MKL               : OFF
--   USE_MKLDNN            : ON
--   USE_MKLDNN_CBLAS      : OFF
--   USE_NCCL              : OFF
--   USE_NNPACK            : ON
--   USE_NUMPY             : ON
--   USE_OBSERVERS         : ON
--   USE_OPENCL            : OFF
--   USE_OPENCV            : OFF
--   USE_OPENMP            : ON
--   USE_TBB               : OFF
--   USE_PROF              : OFF
--   USE_QNNPACK           : ON
--   USE_REDIS             : OFF
--   USE_ROCKSDB           : OFF
--   USE_ZMQ               : OFF
--   USE_DISTRIBUTED       : ON
--     USE_MPI             : OFF
--     USE_GLOO            : ON
--   BUILD_NAMEDTENSOR   : 1
--   Public Dependencies  : Threads::Threads;caffe2::mkldnn
--   Private Dependencies : qnnpack;pytorch_qnnpack;nnpack;cpuinfo;fbgemm;/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/lib/libnuma.so;fp16;gloo;aten_op_header_gen;foxi_loader;rt;gcc_s;gcc;dl
-- Configuring done
-- Generating done
-- Build files have been written to: /build/source/build
Finished running cmake. Run "ccmake build" or "cmake-gui build" to adjust build options and "python setup.py install" to build.
-- std::exception_ptr is supported.
-- NUMA is available
-- Turning off deprecation warning due to glog.
-- Current compiler supports avx2 extension. Will build perfkernels.
-- Current compiler supports avx512f extension. Will build fbgemm.
-- Building using own protobuf under third_party per request.
-- Use custom protobuf build.
-- Caffe2 protobuf include directory: $<BUILD_INTERFACE:/build/source/third_party/protobuf/src>$<INSTALL_INTERFACE:include>
-- Trying to find preferred BLAS backend of choice: MKL
-- MKL_THREADING = OMP
-- MKL_THREADING = OMP
CMake Warning at cmake/Dependencies.cmake:141 (message):
  MKL could not be found.  Defaulting to Eigen
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

CMake Warning at cmake/Dependencies.cmake:160 (message):
  Preferred BLAS (MKL) cannot be found, now searching for a general BLAS
  library
Call Stack (most recent call first):
  CMakeLists.txt:380 (include)

-- MKL_THREADING = OMP
-- Checking for [mkl_intel_lp64 - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel_lp64 - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_intel - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf_lp64 - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_gnu_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_gf - mkl_intel_thread - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel_lp64 - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_intel - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf_lp64 - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_gnu_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_gf - mkl_intel_thread - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel_lp64 - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_intel - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf_lp64 - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_gnu_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_gf - mkl_intel_thread - mkl_core - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_sequential - mkl_core - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_sequential - mkl_core - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_sequential - mkl_core - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_sequential - mkl_core - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_core - gomp - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_core - gomp - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_core - iomp5 - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl_intel_lp64 - mkl_core - pthread - m - dl]
--   Library mkl_intel_lp64: not found
-- Checking for [mkl_intel - mkl_core - pthread - m - dl]
--   Library mkl_intel: not found
-- Checking for [mkl_gf_lp64 - mkl_core - pthread - m - dl]
--   Library mkl_gf_lp64: not found
-- Checking for [mkl_gf - mkl_core - pthread - m - dl]
--   Library mkl_gf: not found
-- Checking for [mkl - guide - pthread - m]
--   Library mkl: not found
-- MKL library not found
-- Checking for [Accelerate]
--   Library Accelerate: BLAS_Accelerate_LIBRARY-NOTFOUND
-- Checking for [vecLib]
--   Library vecLib: BLAS_vecLib_LIBRARY-NOTFOUND
-- Checking for [openblas]
--   Library openblas: BLAS_openblas_LIBRARY-NOTFOUND
-- Checking for [openblas - pthread]
--   Library openblas: BLAS_openblas_LIBRARY-NOTFOUND
-- Checking for [goto2 - gfortran]
--   Library goto2: BLAS_goto2_LIBRARY-NOTFOUND
-- Checking for [goto2 - gfortran - pthread]
--   Library goto2: BLAS_goto2_LIBRARY-NOTFOUND
-- Checking for [acml - gfortran]
--   Library acml: BLAS_acml_LIBRARY-NOTFOUND
-- Checking for [blis]
--   Library blis: BLAS_blis_LIBRARY-NOTFOUND
-- Checking for [ptf77blas - atlas - gfortran]
--   Library ptf77blas: BLAS_ptf77blas_LIBRARY-NOTFOUND
-- Checking for [blas]
--   Library blas: /nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3/lib/libblas.so
-- Found a library with BLAS API (generic).
-- Brace yourself, we are building NNPACK
-- Found PythonInterp: /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/bin/python3.7 (found version "3.7.7")
-- NNPACK backend is x86-64
-- Failed to find LLVM FileCheck
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- git Version: v0.0.0
-- Version: 0.0.0
-- Performing Test HAVE_STD_REGEX -- success
-- Performing Test HAVE_GNU_POSIX_REGEX -- failed to compile
-- Performing Test HAVE_POSIX_REGEX -- success
-- Performing Test HAVE_STEADY_CLOCK -- success
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_C)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/fbgemm/CMakeLists.txt:68 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenMP_C: -fopenmp
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_CXX)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/fbgemm/CMakeLists.txt:68 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenMP_CXX: -fopenmp
** AsmJit Summary **
   ASMJIT_DIR=/build/source/third_party/fbgemm/third_party/asmjit
   ASMJIT_TEST=FALSE
   ASMJIT_TARGET_TYPE=STATIC
   ASMJIT_DEPS=pthread;rt
   ASMJIT_LIBS=asmjit;pthread;rt
   ASMJIT_CFLAGS=-DASMJIT_STATIC
   ASMJIT_PRIVATE_CFLAGS=-Wall;-Wextra;-fno-math-errno;-fno-threadsafe-statics;-DASMJIT_STATIC
   ASMJIT_PRIVATE_CFLAGS_DBG=
   ASMJIT_PRIVATE_CFLAGS_REL=-O2;-fmerge-all-constants
-- Found Numa  (include: /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/include, library: /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/lib/libnuma.so)
-- Using third party subdirectory Eigen.
Python 3.7.7
-- Found PythonInterp: /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/bin/python3.7 (found suitable version "3.7.7", minimum required is "2.7")
-- Could NOT find pybind11 (missing: pybind11_DIR)
-- Could NOT find pybind11 (missing: pybind11_INCLUDE_DIR)
-- Using third_party/pybind11.
-- pybind11 include dirs: /build/source/cmake/../third_party/pybind11/include
-- Adding OpenMP CXX_FLAGS: -fopenmp
-- No OpenMP library needs to be linked against
Generated: /build/source/build/third_party/onnx/onnx/onnx_onnx_torch-ml.proto
Generated: /build/source/build/third_party/onnx/onnx/onnx-operators_onnx_torch-ml.proto
--
-- ******** Summary ********
--   CMake version         : 3.17.0
--   CMake command         : /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/bin/cmake
--   System                : Linux
--   C++ compiler          : /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++
--   C++ compiler version  : 9.3.0
--   CXX flags             :  -Wno-deprecated -fvisibility-inlines-hidden -fopenmp -Wnon-virtual-dtor
--   Build type            : Release
--   Compile definitions   : ONNX_ML=1
--   CMAKE_PREFIX_PATH     : /nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev:/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13:/nix/store/sk0fg37dhmv3f6a7b6flc3vj6kzgxx4i-python3.7-cffi-1.14.0-dev:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3:/nix/store/616wv2cx19id1vlmyqgafsxdghl60z3l-python3.7-pycparser-2.19:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/n88bdh9b8zw55j7mgb6rm8q0vbcp1c8y-python3.7-cffi-1.14.0:/nix/store/bld2ai3z7nh3y4rrfiw9q9h5g0yibvdy-python3.7-click-7.1.1:/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1:/nix/store/1adrbrb250ymy1x5g65n40r45ny71958-python3.7-PyYAML-5.2:/nix/store/8s323bcf2837ix4yhkc428h1ypw9asl5-python3.7-Pillow-6.2.1:/nix/store/c75b1v488pcffwfc22w0cxq0n4881gzv-python3.7-olefile-0.46:/nix/store/36id84qj9lxnckdp744y2fina6ghj6rj-python3.7-six-1.14.0:/nix/store/1gic78yg2m3yzp53lw6q44cmp0d65mdx-python3.7-future-0.18.2:/nix/store/v6v67pk3qr8b08h5f4cczwllbrcpsaiq-python3.7-tensorflow-tensorboard-1.15.0:/nix/store/0xsqp8phnmvc3b6f540l07jm5lif5v2c-python3.7-Werkzeug-0.16.1:/nix/store/1khxfaksshjp393r4x7ccjvk10d37mg6-python3.7-itsdangerous-1.1.0:/nix/store/27wihg5l462cazfrh4b9ph8mf45s6ya4-python3.7-protobuf-3.8.0:/nix/store/yd4aggzf9yyvrbvyx90pbbb2zf2hy6sp-python3.7-google-apputils-0.4.2:/nix/store/p5cy37x15xxhpk50wh16a54i2c3zyfja-python3.7-pytz-2019.3:/nix/store/3i9wd184g0r5al2s2zf4jf17akpp9vwh-python3.7-python-gflags-3.1.2:/nix/store/vds2vrmxwin9dx4xn1hgv2b9v8fb2dgn-python3.7-python-dateutil-2.8.1:/nix/store/5spl4xmmbxqs9bvdqw8crnn7iy31bj04-python3.7-setuptools_scm-3.4.3:/nix/store/2yckr4j5v7hx3mznv5ya97mvmf7v0bs0-python3.7-mox-0.5.3:/nix/store/3hh65994764jmq4j86m7lwlxh5lh284b-python3.7-Markdown-3.1.1:/nix/store/wqrpi0di1jb17gmzim8j58rznz4v6wqf-python3.7-setuptools-45.2.0:/nix/store/b5wbvizpg7lq144swm47561az14rzqhz-python3.7-grpcio-1.28.1:/nix/store/j8jkl36myjbclr6y1zaj5jql9d307abl-python3.7-absl-py-0.9.0:/nix/store/dagvc52hnmmfan7lrhs4pxy9jkw9yjqv-python3.7-wheel-0.33.6
--   CMAKE_INSTALL_PREFIX  : /build/source/torch
--   CMAKE_MODULE_PATH     : /build/source/cmake/Modules
--
--   ONNX version          : 1.6.0
--   ONNX NAMESPACE        : onnx_torch
--   ONNX_BUILD_TESTS      : OFF
--   ONNX_BUILD_BENCHMARKS : OFF
--   ONNX_USE_LITE_PROTO   : OFF
--   ONNXIFI_DUMMY_BACKEND : OFF
--   ONNXIFI_ENABLE_EXT    : OFF
--
--   Protobuf compiler     :
--   Protobuf includes     :
--   Protobuf libraries    :
--   BUILD_ONNX_PYTHON     : OFF
--
-- ******** Summary ********
--   CMake version         : 3.17.0
--   CMake command         : /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/bin/cmake
--   System                : Linux
--   C++ compiler          : /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++
--   C++ compiler version  : 9.3.0
--   CXX flags             :  -Wno-deprecated -fvisibility-inlines-hidden -fopenmp -Wnon-virtual-dtor
--   Build type            : Release
--   Compile definitions   : ONNX_ML=1
--   CMAKE_PREFIX_PATH     : /nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev:/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13:/nix/store/sk0fg37dhmv3f6a7b6flc3vj6kzgxx4i-python3.7-cffi-1.14.0-dev:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3:/nix/store/616wv2cx19id1vlmyqgafsxdghl60z3l-python3.7-pycparser-2.19:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/n88bdh9b8zw55j7mgb6rm8q0vbcp1c8y-python3.7-cffi-1.14.0:/nix/store/bld2ai3z7nh3y4rrfiw9q9h5g0yibvdy-python3.7-click-7.1.1:/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1:/nix/store/1adrbrb250ymy1x5g65n40r45ny71958-python3.7-PyYAML-5.2:/nix/store/8s323bcf2837ix4yhkc428h1ypw9asl5-python3.7-Pillow-6.2.1:/nix/store/c75b1v488pcffwfc22w0cxq0n4881gzv-python3.7-olefile-0.46:/nix/store/36id84qj9lxnckdp744y2fina6ghj6rj-python3.7-six-1.14.0:/nix/store/1gic78yg2m3yzp53lw6q44cmp0d65mdx-python3.7-future-0.18.2:/nix/store/v6v67pk3qr8b08h5f4cczwllbrcpsaiq-python3.7-tensorflow-tensorboard-1.15.0:/nix/store/0xsqp8phnmvc3b6f540l07jm5lif5v2c-python3.7-Werkzeug-0.16.1:/nix/store/1khxfaksshjp393r4x7ccjvk10d37mg6-python3.7-itsdangerous-1.1.0:/nix/store/27wihg5l462cazfrh4b9ph8mf45s6ya4-python3.7-protobuf-3.8.0:/nix/store/yd4aggzf9yyvrbvyx90pbbb2zf2hy6sp-python3.7-google-apputils-0.4.2:/nix/store/p5cy37x15xxhpk50wh16a54i2c3zyfja-python3.7-pytz-2019.3:/nix/store/3i9wd184g0r5al2s2zf4jf17akpp9vwh-python3.7-python-gflags-3.1.2:/nix/store/vds2vrmxwin9dx4xn1hgv2b9v8fb2dgn-python3.7-python-dateutil-2.8.1:/nix/store/5spl4xmmbxqs9bvdqw8crnn7iy31bj04-python3.7-setuptools_scm-3.4.3:/nix/store/2yckr4j5v7hx3mznv5ya97mvmf7v0bs0-python3.7-mox-0.5.3:/nix/store/3hh65994764jmq4j86m7lwlxh5lh284b-python3.7-Markdown-3.1.1:/nix/store/wqrpi0di1jb17gmzim8j58rznz4v6wqf-python3.7-setuptools-45.2.0:/nix/store/b5wbvizpg7lq144swm47561az14rzqhz-python3.7-grpcio-1.28.1:/nix/store/j8jkl36myjbclr6y1zaj5jql9d307abl-python3.7-absl-py-0.9.0:/nix/store/dagvc52hnmmfan7lrhs4pxy9jkw9yjqv-python3.7-wheel-0.33.6
--   CMAKE_INSTALL_PREFIX  : /build/source/torch
--   CMAKE_MODULE_PATH     : /build/source/cmake/Modules
--
--   ONNX version          : 1.4.1
--   ONNX NAMESPACE        : onnx_torch
--   ONNX_BUILD_TESTS      : OFF
--   ONNX_BUILD_BENCHMARKS : OFF
--   ONNX_USE_LITE_PROTO   : OFF
--   ONNXIFI_DUMMY_BACKEND : OFF
--
--   Protobuf compiler     :
--   Protobuf includes     :
--   Protobuf libraries    :
--   BUILD_ONNX_PYTHON     : OFF
-- Could not find CUDA with FP16 support, compiling without torch.CudaHalfTensor
-- Removing -DNDEBUG from compile flags
-- MAGMA not found. Compiling without MAGMA support
-- Could not find hardware support for NEON on this machine.
-- No OMAP3 processor on this machine.
-- No OMAP4 processor on this machine.
-- AVX compiler support found
-- AVX2 compiler support found
-- Cannot find a library with LAPACK API. Not using LAPACK.
disabling CUDA because NOT USE_CUDA is set
-- USE_CUDNN is set to 0. Compiling without cuDNN support
disabling ROCM because NOT USE_ROCM is set
-- MIOpen not found. Compiling without MIOpen support
-- MKLDNN_THREADING = OMP:COMP
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_C)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/ideep/mkl-dnn/cmake/OpenMP.cmake:95 (find_package)
  third_party/ideep/mkl-dnn/CMakeLists.txt:76 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_CXX)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  third_party/ideep/mkl-dnn/cmake/OpenMP.cmake:95 (find_package)
  third_party/ideep/mkl-dnn/CMakeLists.txt:76 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- OpenMP lib: provided by compiler
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
-- VTune profiling environment is unset
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Found MKL-DNN: TRUE
-- GCC 9.3.0: Adding gcc and gcc_s libs to link line
-- NUMA paths:
-- /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/include
-- /nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/lib/libnuma.so
disabling CUDA because USE_CUDA is set false
CMake Deprecation Warning at third_party/sleef/CMakeLists.txt:20 (cmake_policy):
  The OLD behavior for policy CMP0066 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

-- Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY OPENSSL_INCLUDE_DIR)
-- Configuring build for SLEEF-v3.4.0
   Target system: Linux-5.3.0-46-generic
   Target processor: x86_64
   Host system: Linux-5.3.0-46-generic
   Host processor: x86_64
   Detected C compiler: GNU @ /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/gcc
-- Using option `-Wall -Wno-unused -Wno-attributes -Wno-unused-result -Wno-psabi -ffp-contract=off -fno-math-errno -fno-trapping-math` to compile libsleef
-- Building shared libs : OFF
-- MPFR : LIB_MPFR-NOTFOUND
-- GMP : LIBGMP-NOTFOUND
-- RT : /nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/librt.so
-- FFTW3 : LIBFFTW3-NOTFOUND
-- OPENSSL :
-- SDE : SDE_COMMAND-NOTFOUND
-- RUNNING_ON_TRAVIS : 0
-- COMPILER_SUPPORTS_OPENMP : 1
AT_INSTALL_INCLUDE_DIR include/ATen/core
core header install: /build/source/build/aten/src/ATen/core/TensorBody.h
core header install: /build/source/build/aten/src/ATen/core/TensorMethods.h
-- NCCL operators skipped due to no CUDA support
-- Including IDEEP operators
-- Excluding image processing operators due to no opencv
-- Excluding video processing operators due to no opencv
-- MPI operators skipped due to no MPI support
-- Include Observer library
-- /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++ /build/source/caffe2/../torch/abi-check.cpp -o /build/source/build/abi-check
-- Determined _GLIBCXX_USE_CXX11_ABI=1
-- Building c10d without CUDA/ROCm support
CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_C)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  caffe2/CMakeLists.txt:825 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:272 (message):
  The package name passed to `find_package_handle_standard_args` (OpenMP_CXX)
  does not match the name of the calling package (OpenMP).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/FindOpenMP.cmake:565 (find_package_handle_standard_args)
  caffe2/CMakeLists.txt:825 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- pytorch is compiling with OpenMP.
OpenMP CXX_FLAGS: -fopenmp.
OpenMP libraries: /nix/store/n587ax9k9rc5cxm66aiibsss60pqk6b4-gcc-9.3.0-lib/lib/libgomp.so;/nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libpthread.so.
-- Caffe2 is compiling with OpenMP.
OpenMP CXX_FLAGS: -fopenmp.
OpenMP libraries: /nix/store/n587ax9k9rc5cxm66aiibsss60pqk6b4-gcc-9.3.0-lib/lib/libgomp.so;/nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libpthread.so.
-- Using ATen parallel backend: OMP
-- Using lib/python3.7/site-packages as python relative installation path
CMake Warning at CMakeLists.txt:583 (message):
  Generated cmake files are only fully tested if one builds with system glog,
  gflags, and protobuf.  Other settings may generate files that are not well
  tested.

--
-- ******** Summary ********
-- General:
--   CMake version         : 3.17.0
--   CMake command         : /nix/store/f4vmcp2c20mq7vj4jjm70ps3nnm09mfa-cmake-3.17.0/bin/cmake
--   System                : Linux
--   C++ compiler          : /nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/g++
--   C++ compiler id       : GNU
--   C++ compiler version  : 9.3.0
--   BLAS                  : MKL
--   CXX flags             :  -Wno-deprecated -fvisibility-inlines-hidden -fopenmp -DUSE_FBGEMM -DBUILD_NAMEDTENSOR -DUSE_QNNPACK -DUSE_PYTORCH_QNNPACK -O2 -fPIC -Wno-narrowing -Wall -Wextra -Wno-missing-field-initializers -Wno-type-limits -Wno-array-bounds -Wno-unknown-pragmas -Wno-sign-compare -Wno-unused-parameter -Wno-unused-variable -Wno-unused-function -Wno-unused-result -Wno-strict-overflow -Wno-strict-aliasing -Wno-error=deprecated-declarations -Wno-stringop-overflow -Wno-error=pedantic -Wno-error=redundant-decls -Wno-error=old-style-cast -fdiagnostics-color=always -faligned-new -Wno-unused-but-set-variable -Wno-maybe-uninitialized -fno-math-errno -fno-trapping-math -Wno-stringop-overflow
--   Build type            : Release
--   Compile definitions   : ONNX_ML=1;ONNX_NAMESPACE=onnx_torch;HAVE_MMAP=1;_FILE_OFFSET_BITS=64;HAVE_SHM_OPEN=1;HAVE_SHM_UNLINK=1;HAVE_MALLOC_USABLE_SIZE=1
--   CMAKE_PREFIX_PATH     : /nix/store/80g4wr164wpdifd976nxv5py5pw9mlic-blas-3-dev:/nix/store/n6p8zwyiic4i79vpc7pjcfvb2j5h3y9x-blas-3:/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13:/nix/store/sk0fg37dhmv3f6a7b6flc3vj6kzgxx4i-python3.7-cffi-1.14.0-dev:/nix/store/y1f478vsrdbym1x0vikpw2x63spbdfdp-libffi-3.3-dev:/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3:/nix/store/616wv2cx19id1vlmyqgafsxdghl60z3l-python3.7-pycparser-2.19:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7:/nix/store/n88bdh9b8zw55j7mgb6rm8q0vbcp1c8y-python3.7-cffi-1.14.0:/nix/store/bld2ai3z7nh3y4rrfiw9q9h5g0yibvdy-python3.7-click-7.1.1:/nix/store/lhrrkjmy3r4dxrwyja77q2djhdv1b328-python3.7-numpy-1.18.1:/nix/store/1adrbrb250ymy1x5g65n40r45ny71958-python3.7-PyYAML-5.2:/nix/store/8s323bcf2837ix4yhkc428h1ypw9asl5-python3.7-Pillow-6.2.1:/nix/store/c75b1v488pcffwfc22w0cxq0n4881gzv-python3.7-olefile-0.46:/nix/store/36id84qj9lxnckdp744y2fina6ghj6rj-python3.7-six-1.14.0:/nix/store/1gic78yg2m3yzp53lw6q44cmp0d65mdx-python3.7-future-0.18.2:/nix/store/v6v67pk3qr8b08h5f4cczwllbrcpsaiq-python3.7-tensorflow-tensorboard-1.15.0:/nix/store/0xsqp8phnmvc3b6f540l07jm5lif5v2c-python3.7-Werkzeug-0.16.1:/nix/store/1khxfaksshjp393r4x7ccjvk10d37mg6-python3.7-itsdangerous-1.1.0:/nix/store/27wihg5l462cazfrh4b9ph8mf45s6ya4-python3.7-protobuf-3.8.0:/nix/store/yd4aggzf9yyvrbvyx90pbbb2zf2hy6sp-python3.7-google-apputils-0.4.2:/nix/store/p5cy37x15xxhpk50wh16a54i2c3zyfja-python3.7-pytz-2019.3:/nix/store/3i9wd184g0r5al2s2zf4jf17akpp9vwh-python3.7-python-gflags-3.1.2:/nix/store/vds2vrmxwin9dx4xn1hgv2b9v8fb2dgn-python3.7-python-dateutil-2.8.1:/nix/store/5spl4xmmbxqs9bvdqw8crnn7iy31bj04-python3.7-setuptools_scm-3.4.3:/nix/store/2yckr4j5v7hx3mznv5ya97mvmf7v0bs0-python3.7-mox-0.5.3:/nix/store/3hh65994764jmq4j86m7lwlxh5lh284b-python3.7-Markdown-3.1.1:/nix/store/wqrpi0di1jb17gmzim8j58rznz4v6wqf-python3.7-setuptools-45.2.0:/nix/store/b5wbvizpg7lq144swm47561az14rzqhz-python3.7-grpcio-1.28.1:/nix/store/j8jkl36myjbclr6y1zaj5jql9d307abl-python3.7-absl-py-0.9.0:/nix/store/dagvc52hnmmfan7lrhs4pxy9jkw9yjqv-python3.7-wheel-0.33.6
--   CMAKE_INSTALL_PREFIX  : /build/source/torch
--
--   TORCH_VERSION         : 1.4.1
--   CAFFE2_VERSION        : 1.4.1
--   BUILD_CAFFE2_MOBILE   : ON
--   USE_STATIC_DISPATCH   : OFF
--   BUILD_BINARY          : OFF
--   BUILD_CUSTOM_PROTOBUF : ON
--     Link local protobuf : ON
--   BUILD_DOCS            :
--   BUILD_PYTHON          : True
--     Python version      : 3.7.7
--     Python executable   : /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/bin/python3.7
--     Pythonlibs version  : 3.7.7
--     Python library      : /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/lib/libpython3.7m.so.1.0
--     Python includes     : /nix/store/ihy2vly61ndky6qlv1q4dfdiv28vszkh-python3-3.7.7/include/python3.7m
--     Python site-packages: lib/python3.7/site-packages
--   BUILD_CAFFE2_OPS      : ON
--   BUILD_SHARED_LIBS     : ON
--   BUILD_TEST            : True
--   BUILD_JNI             : OFF
--   INTERN_BUILD_MOBILE   :
--   USE_ASAN              : OFF
--   USE_CUDA              : OFF
--   USE_ROCM              : OFF
--   USE_EIGEN_FOR_BLAS    : ON
--   USE_FBGEMM            : ON
--   USE_FFMPEG            : OFF
--   USE_GFLAGS            : OFF
--   USE_GLOG              : OFF
--   USE_LEVELDB           : OFF
--   USE_LITE_PROTO        : OFF
--   USE_LMDB              : OFF
--   USE_METAL             : OFF
--   USE_MKL               : OFF
--   USE_MKLDNN            : ON
--   USE_MKLDNN_CBLAS      : OFF
--   USE_NCCL              : OFF
--   USE_NNPACK            : ON
--   USE_NUMPY             : ON
--   USE_OBSERVERS         : ON
--   USE_OPENCL            : OFF
--   USE_OPENCV            : OFF
--   USE_OPENMP            : ON
--   USE_TBB               : OFF
--   USE_PROF              : OFF
--   USE_QNNPACK           : ON
--   USE_REDIS             : OFF
--   USE_ROCKSDB           : OFF
--   USE_ZMQ               : OFF
--   USE_DISTRIBUTED       : ON
--     USE_MPI             : OFF
--     USE_GLOO            : ON
--   BUILD_NAMEDTENSOR   : 1
--   Public Dependencies  : Threads::Threads;caffe2::mkldnn
--   Private Dependencies : qnnpack;pytorch_qnnpack;nnpack;cpuinfo;fbgemm;/nix/store/9lnl22f66yqmdmk05mak6bgnl8c79g0z-numactl-2.0.13/lib/libnuma.so;fp16;gloo;aten_op_header_gen;foxi_loader;rt;gcc_s;gcc;dl
-- Configuring done
-- Generating done
-- Build files have been written to: /build/source/build
Building wheel torch-1.4.1
-- Building version 1.4.1
cmake --build . --target install --config Release -- -j 8
</pre>
