From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python35Packages.scipy fails to build
Date: Wed, 25 Dec 2019 14:25:19 +0000
Message-ID: <76499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76499
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following shell.nix:
```
let
  pkgs = import <nixpkgs> {};
in
  pkgs.mkShell {
    name = "simpleEnv";
    buildInputs = with pkgs; [
      python35Packages.virtualenv
      python35Packages.virtualenvwrapper
      python35Packages.pip
      python35Packages.setuptools
      python35Packages.numpy
      python35Packages.scikitlearn
      python35Packages.scipy
      python35Packages.matplotlib
      python35Packages.pytorch
      python35Packages.pillow
    ];
   shellHook = ''
      '';
  }
```
```
nixos-version
19.09.1549.45ea6092203 (Loris)
```
```
plementation 'sqlite(3.28.0)+pysqlite'
FAILED test/orm/test_unitofwork.py::EnsurePKSortableTest::test_exception_persistent_flush_py3k
=========== 1 failed, 8478 passed, 960 skipped in 569.16s (0:09:29) ============
f951: Warning: command line option ‘-Wformat=1’ is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option ‘-Wformat-security’ is valid for C/C++/ObjC/ObjC++ but not for Fortran
creating build/lib.linux-x86_64-3.5/scipy/sparse/linalg/eigen
creating build/lib.linux-x86_64-3.5/scipy/sparse/linalg/eigen/arpack
/nix/store/2pvyavbxsdbyaxra5zzc8r6rxbpr8zc4-gfortran-wrapper-7.4.0/bin/gfortran -Wall -g -Wall -g -shared build/temp.linux-x86_64-3.5/build/src.linux-x86_64-3.5/build/src.linux-x86_64-3.5/scipy/sparse/linalg/eigen/arpack/_arpackmodule.o build/temp.linux-x86_64-3.5/build/src.linux-x86_64-3.5/build/src.linux-x86_64-3.5/build/src.linux-x86_64-3.5/scipy/sparse/linalg/eigen/arpack/fortranobject.o build/temp.linux-x86_64-3.5/build/src.linux-x86_64-3.5/build/src.linux-x86_64-3.5/scipy/sparse/linalg/eigen/arpack/_arpack-f2pywrappers.o -L/nix/store/mh4hwd7j35l9gich02nswlnayfrs1yji-openblas-0.3.7/lib -L/nix/store/hv79vzgcdl26rjvcr4y9lnaq9dkcc5kf-gfortran-7.4.0-lib/lib -L/nix/store/hv79vzgcdl26rjvcr4y9lnaq9dkcc5kf-gfortran-7.4.0-lib/lib -L/nix/store/xvd3qpm9shw0vpw70wrjjzqnfl81slr7-python3-3.5.9/lib -Lbuild/temp.linux-x86_64-3.5 -larpack_scipy -lopenblas -lopenblas -lpython3.5m -lgfortran -o build/lib.linux-x86_64-3.5/scipy/sparse/linalg/eigen/arpack/_arpack.cpython-35m-x86_64-linux-gnu.so -Wl,--version-script=build/temp.linux-x86_64-3.5/link-version-scipy.sparse.linalg.eigen.arpack._arpack.map
........................................................................ [ 53%]
........................................................................ [ 53%]
building 'scipy.sparse.csgraph._shortest_path' extension
compiling C sources
C compiler: gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC

creating build/temp.linux-x86_64-3.5/scipy/sparse/csgraph
compile options: '-I/nix/store/na4q3dhghdl4956d3r2gkjyd1vxn6b6q-python3.5-numpy-1.17.2/lib/python3.5/site-packages/numpy/core/include -I/nix/store/na4q3dhghdl4956d3r2gkjyd1vxn6b6q-python3.5-numpy-1.17.2/lib/python3.5/site-packages/numpy/core/include -I/nix/store/xvd3qpm9shw0vpw70wrjjzqnfl81slr7-python3-3.5.9/include/python3.5m -c'
gcc: scipy/sparse/csgraph/_shortest_path.c
........................................................................ [ 53%]
In file included from /nix/store/na4q3dhghdl4956d3r2gkjyd1vxn6b6q-python3.5-numpy-1.17.2/lib/python3.5/site-packages/numpy/core/include/numpy/ndarraytypes.h:1830:0,
                 from /nix/store/na4q3dhghdl4956d3r2gkjyd1vxn6b6q-python3.5-numpy-1.17.2/lib/python3.5/site-packages/numpy/core/include/numpy/ndarrayobject.h:12,
                 from /nix/store/na4q3dhghdl4956d3r2gkjyd1vxn6b6q-python3.5-numpy-1.17.2/lib/python3.5/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from scipy/sparse/csgraph/_shortest_path.c:598:
/nix/store/na4q3dhghdl4956d3r2gkjyd1vxn6b6q-python3.5-numpy-1.17.2/lib/python3.5/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:17:2: warning: #warning "Using deprecated NumPy API, disable it with " "#define NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it with " \
  ^~~~~~~
scipy/sparse/csgraph/_shortest_path.c: In function ‘__pyx_f_5scipy_6sparse_7csgraph_14_shortest_path__floyd_warshall’:
scipy/sparse/csgraph/_shortest_path.c:4875:35: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
     for (__pyx_t_7 = 0; __pyx_t_7 < __pyx_t_6; __pyx_t_7+=1) {
                                   ^
scipy/sparse/csgraph/_shortest_path.c:4887:53: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
       for (__pyx_t_10 = (__pyx_v_i + 1); __pyx_t_10 < __pyx_t_9; __pyx_t_10+=1) {
                                                     ^
scipy/sparse/csgraph/_shortest_path.c:5157:35: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
     for (__pyx_t_7 = 0; __pyx_t_7 < __pyx_t_6; __pyx_t_7+=1) {
                                   ^
scipy/sparse/csgraph/_shortest_path.c:5169:39: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
       for (__pyx_t_10 = 0; __pyx_t_10 < __pyx_t_9; __pyx_t_10+=1) {
                                       ^
scipy/sparse/csgraph/_shortest_path.c:5211:41: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
         for (__pyx_t_29 = 0; __pyx_t_29 < __pyx_t_28; __pyx_t_29+=1) {
                                         ^
scipy/sparse/csgraph/_shortest_path.c:5296:35: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
     for (__pyx_t_7 = 0; __pyx_t_7 < __pyx_t_6; __pyx_t_7+=1) {
                                   ^
scipy/sparse/csgraph/_shortest_path.c:5308:39: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
       for (__pyx_t_10 = 0; __pyx_t_10 < __pyx_t_9; __pyx_t_10+=1) {
                                       ^
scipy/sparse/csgraph/_shortest_path.c:5350:41: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
         for (__pyx_t_29 = 0; __pyx_t_29 < __pyx_t_28; __pyx_t_29+=1) {
                                         ^
........................................................................ [ 53%]
scipy/sparse/csgraph/_shortest_path.c: In function ‘__pyx_f_5scipy_6sparse_7csgraph_14_shortest_path__bellman_ford_directed’:
scipy/sparse/csgraph/_shortest_path.c:10537:146: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
         for (__pyx_t_19 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_17 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_19 < __pyx_t_18; __pyx_t_19+=1) {
                                                                                                                                                  ^
scipy/sparse/csgraph/_shortest_path.c:10737:144: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
       for (__pyx_t_13 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_35 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_13 < __pyx_t_18; __pyx_t_13+=1) {
                                                                                                                                                ^
scipy/sparse/csgraph/_shortest_path.c: In function ‘__pyx_f_5scipy_6sparse_7csgraph_14_shortest_path__bellman_ford_undirected’:
scipy/sparse/csgraph/_shortest_path.c:11044:146: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
         for (__pyx_t_19 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_17 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_19 < __pyx_t_18; __pyx_t_19+=1) {
                                                                                                                                                  ^
scipy/sparse/csgraph/_shortest_path.c:11308:144: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
       for (__pyx_t_13 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_38 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_13 < __pyx_t_18; __pyx_t_13+=1) {
                                                                                                                                                ^
scipy/sparse/csgraph/_shortest_path.c: In function ‘__pyx_f_5scipy_6sparse_7csgraph_14_shortest_path__johnson_add_weights’:
scipy/sparse/csgraph/_shortest_path.c:13217:132: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
     for (__pyx_t_8 = (*((int *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_6 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_8 < __pyx_t_7; __pyx_t_8+=1) {
                                                                                                                                    ^
scipy/sparse/csgraph/_shortest_path.c: In function ‘__pyx_f_5scipy_6sparse_7csgraph_14_shortest_path__johnson_directed’:
scipy/sparse/csgraph/_shortest_path.c:13471:144: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
       for (__pyx_t_15 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_13 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_15 < __pyx_t_14; __pyx_t_15+=1) {
                                                                                                                                                ^
scipy/sparse/csgraph/_shortest_path.c:13618:140: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
     for (__pyx_t_4 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_24 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_4 < __pyx_t_14; __pyx_t_4+=1) {
                                                                                                                                            ^
scipy/sparse/csgraph/_shortest_path.c: In function ‘__pyx_f_5scipy_6sparse_7csgraph_14_shortest_path__johnson_undirected’:
scipy/sparse/csgraph/_shortest_path.c:13900:144: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
       for (__pyx_t_15 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_13 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_15 < __pyx_t_14; __pyx_t_15+=1) {
                                                                                                                                                ^
scipy/sparse/csgraph/_shortest_path.c:14080:140: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
     for (__pyx_t_4 = (*((int const  *) ( /* dim=0 */ (__pyx_v_csr_indptr.data + __pyx_t_25 * __pyx_v_csr_indptr.strides[0]) ))); __pyx_t_4 < __pyx_t_14; __pyx_t_4+=1) {
                                                                                                                                            ^
........................................................................ [ 54%]
[ 56%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/fully_connected_op.cc.o
........................................................................ [ 54%]
[ 56%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/fused_rowwise_8bit_conversion_ops.cc.o
........................................................................ [ 54%]
........................................................................ [ 54%]
........................................................................ [ 54%]
[ 56%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/fused_rowwise_random_quantization_ops.cc.o
........................................................................ [ 54%]
........................................................................ [ 54%]
........................................................................ [ 54%]
........................................................................ [ 54%]
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/gather_fused_8bit_rowwise_op.cc.o
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/gather_op.cc.o
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/gather_ranges_to_dense_op.cc.o
........................................................................ [ 54%]
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/generate_proposals_op.cc.o
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/given_tensor_byte_string_to_uint8_fill_op.cc.o
........................................................................ [ 54%]
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/given_tensor_fill_op.cc.o
........................................................................ [ 54%]
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/glu_op.cc.o
........................................................................ [ 54%]
[ 57%] Building CXX object caffe2/CMakeFiles/caffe2.dir/operators/group_norm_op.cc.o
........................................................................ [ 54%]
........................................................................ [ 54%]
builder for '/nix/store/psna8y6fqripggpy9bmnxi6sfgv02nm9-python3.5-SQLAlchemy-1.3.6.drv' failed with exit code 1
cannot build derivation '/nix/store/8j5gdcnw6ql0q55icdkaqv2j4n948yzm-python3.5-sphinx-1.8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p8axhzdj1bw32ps8nlcbkivf0ldz5ira-python3.5-joblib-0.13.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kzcrcg2mp8rwj7lg7kn4c6m55b6g6xn9-python3.5-matplotlib-3.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/48drbcc60lqvgb03g6mjdiwj01g2csfs-python3.5-scipy-1.3.1.drv', '/nix/store/64f3iyy8wwxzr84scxv76l1in1w41b3w-python3.5-pytorch-1.0.0.drv', '/nix/store/kzcrcg2mp8rwj7lg7kn4c6m55b6g6xn9-python3.5-matplotlib-3.1.1.drv', '/nix/store/q291qhnspsz41cqi43yi380w3dsnwlic-python3.5-scikit-learn-0.21.2.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76499
