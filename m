From: "avitex" <avitex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caffe python bindings seem to be broken
Date: Sun, 16 Jun 2019 09:14:41 +0000
Message-ID: <63191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63191
X-GitHub-Login: avitex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Python interface for package `caffe` is not being built, and the corresponding `site-packages` does not contain the python sources.

### Steps to reproduce
```
nix-build '<nixpkgs>' -A python3Packages.caffe --check
```
## Technical details
```
- system: `"x86_64-linux"`
- host os: `Linux 4.19.45, NixOS, 19.03.172866.4649b6ef4b5 (Koi)`
- multi-user?: `yes`

- sandbox: `yes`
- version: `nix-env (Nix) 2.2.2`
- channels(avitex): `""`
- channels(root): `"nixos-19.03.172866.4649b6ef4b5, nixos-unstable-19.09pre180443.4dd5c93998d"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
As per the build log below:
```
Python interface is disabled or not all required dependencies found. Building without it...
```
- Looking at the nix expression, there [was a commit that hardcoded the prefix `3` in the `python_version` build variable](https://github.com/NixOS/nixpkgs/commit/4b2336ea283707686c3a1f674e03add420720dd4#diff-68dbed22ba699939665c51fb740a95b5R56) along with a patch changing some cmake scripts that check python versions.

- The resulting site-packages directory for caffe only contains the proto directory:
```
$ ls /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib/python3.7/site-packages/caffe/ -l 
-a
total 12
dr-xr-xr-x 3 root root 4096 Jan  1  1970 .
dr-xr-xr-x 3 root root 4096 Jan  1  1970 ..
dr-xr-xr-x 2 root root 4096 Jan  1  1970 proto
```
---

  **Build log**
```
$ nix-build '<nixpkgs>' -A python3Packages.caffe --check
checking outputs of '/nix/store/ssafxk1arplvq6nz9srdsnl24rjjx5ig-caffe-1.0.drv'...
unpacking sources
unpacking source archive /nix/store/s6skhxnbcadba928qkm302q6hgifzbfb-source
source root is source
patching sources
applying patch /nix/store/cb3la5437bfsl1dbxxp05xgsrf5543bv-darwin.patch
patching file Makefile
patching file cmake/Dependencies.cmake
applying patch /nix/store/kws6sr71ysyzqvp70l4zypbkijz5i1b5-python.patch
patching file CMakeLists.txt
patching file cmake/Dependencies.cmake
Hunk #1 succeeded at 129 (offset -12 lines).
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include -DCMAKE_INSTALL_LIBDIR=/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0 -Dpython_version=33.7 -DBLAS=open -DCPU_ONLY=ON -DUSE_NCCL=OFF -DUSE_LEVELDB=ON -DUSE_LMDB=ON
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
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Boost version: 1.67.0
-- Found the following Boost libraries:
--   system
--   thread
--   filesystem
--   chrono
--   date_time
--   atomic
-- Found GFlags: /nix/store/6vr4qvpgp0fiwai93y231dh6wl2dfsmc-google-gflags-2.2.2/include
-- Found gflags  (include: /nix/store/6vr4qvpgp0fiwai93y231dh6wl2dfsmc-google-gflags-2.2.2/include, library: /nix/store/6vr4qvpgp0fiwai93y231dh6wl2dfsmc-google-gflags-2.2.2/lib/libgflags.so)
-- Found Glog: /nix/store/7y27ws27zj0nnic5nxi6lzsyv84y5aws-glog-0.3.5/include
-- Found glog    (include: /nix/store/7y27ws27zj0nnic5nxi6lzsyv84y5aws-glog-0.3.5/include, library: /nix/store/7y27ws27zj0nnic5nxi6lzsyv84y5aws-glog-0.3.5/lib/libglog.so)
-- Found Protobuf: /nix/store/pg7jq8fyvinw9gypywwqdcf7d03295lk-protobuf-3.6.1/lib/libprotobuf.so;-lpthread (found version "3.6.1")
-- Found PROTOBUF Compiler: /nix/store/pg7jq8fyvinw9gypywwqdcf7d03295lk-protobuf-3.6.1/bin/protoc
-- HDF5: Using hdf5 compiler wrapper to determine C configuration
-- HDF5: Using hdf5 compiler wrapper to determine CXX configuration
-- Found HDF5: /nix/store/fq42mgyyxwcr9p5h7zw840bw0ysj2jhr-hdf5-1.10.4/lib/libhdf5_cpp.so;/nix/store/fq42mgyyxwcr9p5h7zw840bw0ysj2jhr-hdf5-1.10.4/lib/libhdf5.so;/nix/store/iiymx8j7nlar3gc23lfkcscvr61fng8s-zlib-1.2.11/lib/libz.so;/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libdl.so;/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libm.so (found version "1.10.4") found components:  HL
-- Found LMDB: /nix/store/lxkm1g2la3f1dlbnrg6g55aka3vjiarq-lmdb-0.9.23-dev/include
-- Found lmdb    (include: /nix/store/lxkm1g2la3f1dlbnrg6g55aka3vjiarq-lmdb-0.9.23-dev/include, library: /nix/store/473kyhy5pah6vhhhfqnbj1ha69810chi-lmdb-0.9.23/lib/liblmdb.so)
-- Found LevelDB: /nix/store/3l43i82m5cp78w0zljar73sk2zvc4926-leveldb-1.20/include
-- Found LevelDB (include: /nix/store/3l43i82m5cp78w0zljar73sk2zvc4926-leveldb-1.20/include, library: /nix/store/3l43i82m5cp78w0zljar73sk2zvc4926-leveldb-1.20/lib/libleveldb.so)
-- Found Snappy: /nix/store/0c4zfrj5hz330f1mrmfnvh5bzqsxysjb-snappy-1.1.7-dev/include
-- Found Snappy  (include: /nix/store/0c4zfrj5hz330f1mrmfnvh5bzqsxysjb-snappy-1.1.7-dev/include, library: /nix/store/lmh9ghczkfcf4w4s6sa1gw2mpdqjz1hl-snappy-1.1.7/lib/libsnappy.so)
-- -- CUDA is disabled. Building without it...
-- OpenCV found (/nix/store/531f2qapag4cb9585ynvaf6zxh9z44z0-opencv-3.4.5/share/OpenCV)
-- Found OpenBLAS libraries: /nix/store/xdbgf0gl78ai3p4k90kxqjwvmckw3sw9-openblas-0.3.5/lib/libopenblas.so
-- Found OpenBLAS include: /nix/store/xdbgf0gl78ai3p4k90kxqjwvmckw3sw9-openblas-0.3.5/include
-- Found PythonInterp: /nix/store/dwi186iqm6p3kfncfsl62fbfwfry1yci-python3-3.7.3/bin/python3 (found suitable version "3.7.3", minimum required is "3.0")
-- Found PythonLibs: /nix/store/dwi186iqm6p3kfncfsl62fbfwfry1yci-python3-3.7.3/lib/libpython3.7m.so (found suitable version "3.7.3", minimum required is "3.0")
-- Found NumPy: /nix/store/gwc3rs9hc3h3fdjcf8zq40yggj4kx3pb-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/include (found suitable version "1.16.1", minimum required is "1.7.1")
-- NumPy ver. 1.16.1 found (include: /nix/store/gwc3rs9hc3h3fdjcf8zq40yggj4kx3pb-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/include)
-- Boost version: 1.67.0
-- Found the following Boost libraries:
--   python37
-- Found Doxygen: /nix/store/2zhqmbjcsidsg3l4lfpfmwbbqqrlqwvj-doxygen-1.8.15/bin/doxygen (found version "1.8.15") found components:  doxygen missing components:  dot
-- Python interface is disabled or not all required dependencies found. Building without it...
-- Detected Doxygen OUTPUT_DIRECTORY: ./doxygen/
-- Could NOT find Git (missing: GIT_EXECUTABLE)
--
-- ******************* Caffe Configuration Summary *******************
-- General:
--   Version           :   1.0.0
--   Git               :   unknown
--   System            :   Linux
--   C++ compiler      :   /nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/g++
--   Release CXX flags :   -O3 -DNDEBUG -fPIC -Wall -Wno-sign-compare -Wno-uninitialized
--   Debug CXX flags   :   -g -fPIC -Wall -Wno-sign-compare -Wno-uninitialized
--   Build type        :   Release
--
--   BUILD_SHARED_LIBS :   ON
--   BUILD_python      :   ON
--   BUILD_matlab      :   OFF
--   BUILD_docs        :   ON
--   CPU_ONLY          :   ON
--   USE_OPENCV        :   ON
--   USE_LEVELDB       :   ON
--   USE_LMDB          :   ON
--   USE_NCCL          :   OFF
--   ALLOW_LMDB_NOLOCK :   OFF
--
-- Dependencies:
--   BLAS              :   Yes (open)
--   Boost             :   Yes (ver. 1.67)
--   glog              :   Yes
--   gflags            :   Yes
--   protobuf          :   Yes (ver. 3.6.1)
--   lmdb              :   Yes (ver. 0.9.23)
--   LevelDB           :   Yes (ver. 1.20)
--   Snappy            :   Yes (ver. ..)
--   OpenCV            :   Yes (ver. 3.4.5)
--   CUDA              :   No
--
-- Documentaion:
--   Doxygen           :   /nix/store/2zhqmbjcsidsg3l4lfpfmwbbqqrlqwvj-doxygen-1.8.15/bin/doxygen (1.8.15)
--   config_file       :   /build/source/.Doxyfile
--
-- Install:
--   Install path      :   /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0
--
-- Configuring done
-- Generating done
-- Build files have been written to: /build/source/build
building
build flags: -j8 -l8 SHELL=/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash
[  0%] Running C++/Python protocol buffer compiler on /build/source/src/caffe/proto/caffe.proto
Scanning dependencies of target proto
[  1%] Building CXX object src/caffe/CMakeFiles/proto.dir/__/__/include/caffe/proto/caffe.pb.cc.o
[  1%] Linking CXX static library ../../lib/libproto.a
[  1%] Built target proto
Scanning dependencies of target caffe
[  1%] Building CXX object src/caffe/CMakeFiles/caffe.dir/blob.cpp.o
[  1%] Building CXX object src/caffe/CMakeFiles/caffe.dir/common.cpp.o
[  3%] Building CXX object src/caffe/CMakeFiles/caffe.dir/data_transformer.cpp.o
[  4%] Building CXX object src/caffe/CMakeFiles/caffe.dir/internal_thread.cpp.o
[  4%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layer.cpp.o
[  6%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/absval_layer.cpp.o
[  6%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/accuracy_layer.cpp.o
[  6%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layer_factory.cpp.o
[  7%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/argmax_layer.cpp.o
[  7%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/base_conv_layer.cpp.o
[  9%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/base_data_layer.cpp.o
[  9%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/batch_norm_layer.cpp.o
[ 10%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/batch_reindex_layer.cpp.o
[ 10%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/bias_layer.cpp.o
[ 12%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/bnll_layer.cpp.o
[ 12%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/concat_layer.cpp.o
[ 14%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/contrastive_loss_layer.cpp.o
[ 14%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/conv_layer.cpp.o
[ 15%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/crop_layer.cpp.o
[ 15%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_conv_layer.cpp.o
[ 17%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_lcn_layer.cpp.o
[ 17%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_lrn_layer.cpp.o
[ 17%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_pooling_layer.cpp.o
[ 18%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_relu_layer.cpp.o
[ 18%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_sigmoid_layer.cpp.o
[ 20%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_softmax_layer.cpp.o
[ 20%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_tanh_layer.cpp.o
[ 21%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/data_layer.cpp.o
[ 21%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/deconv_layer.cpp.o
[ 23%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/dropout_layer.cpp.o
[ 23%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/dummy_data_layer.cpp.o
[ 25%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/eltwise_layer.cpp.o
[ 25%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/elu_layer.cpp.o
[ 26%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/euclidean_loss_layer.cpp.o
[ 26%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/embed_layer.cpp.o
[ 28%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/exp_layer.cpp.o
[ 28%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/filter_layer.cpp.o
[ 29%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/flatten_layer.cpp.o
[ 29%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/hdf5_data_layer.cpp.o
[ 31%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/hdf5_output_layer.cpp.o
[ 31%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/hinge_loss_layer.cpp.o
[ 32%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/im2col_layer.cpp.o
[ 32%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/image_data_layer.cpp.o
[ 32%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/infogain_loss_layer.cpp.o
[ 34%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/inner_product_layer.cpp.o
[ 34%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/input_layer.cpp.o
[ 35%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/log_layer.cpp.o
[ 35%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/loss_layer.cpp.o
[ 37%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/lrn_layer.cpp.o
[ 37%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/lstm_layer.cpp.o
[ 39%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/lstm_unit_layer.cpp.o
[ 39%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/memory_data_layer.cpp.o
[ 40%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/multinomial_logistic_loss_layer.cpp.o
[ 40%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/mvn_layer.cpp.o
[ 42%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/neuron_layer.cpp.o
[ 42%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/parameter_layer.cpp.o
[ 43%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/pooling_layer.cpp.o
[ 43%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/power_layer.cpp.o
[ 45%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/prelu_layer.cpp.o
[ 45%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/recurrent_layer.cpp.o
[ 46%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/reduction_layer.cpp.o
[ 46%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/relu_layer.cpp.o
[ 48%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/reshape_layer.cpp.o
[ 48%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/rnn_layer.cpp.o
[ 48%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/scale_layer.cpp.o
[ 50%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/sigmoid_cross_entropy_loss_layer.cpp.o
[ 50%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/sigmoid_layer.cpp.o
[ 51%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/silence_layer.cpp.o
[ 51%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/slice_layer.cpp.o
[ 53%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/softmax_layer.cpp.o
[ 53%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/softmax_loss_layer.cpp.o
[ 54%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/split_layer.cpp.o
[ 54%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/spp_layer.cpp.o
[ 56%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/tanh_layer.cpp.o
[ 56%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/threshold_layer.cpp.o
[ 57%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/tile_layer.cpp.o
[ 57%] Building CXX object src/caffe/CMakeFiles/caffe.dir/layers/window_data_layer.cpp.o
[ 59%] Building CXX object src/caffe/CMakeFiles/caffe.dir/net.cpp.o
[ 59%] Building CXX object src/caffe/CMakeFiles/caffe.dir/parallel.cpp.o
[ 60%] Building CXX object src/caffe/CMakeFiles/caffe.dir/solver.cpp.o
[ 60%] Building CXX object src/caffe/CMakeFiles/caffe.dir/solvers/adadelta_solver.cpp.o
[ 62%] Building CXX object src/caffe/CMakeFiles/caffe.dir/solvers/adagrad_solver.cpp.o
[ 62%] Building CXX object src/caffe/CMakeFiles/caffe.dir/solvers/adam_solver.cpp.o
[ 64%] Building CXX object src/caffe/CMakeFiles/caffe.dir/solvers/nesterov_solver.cpp.o
[ 64%] Building CXX object src/caffe/CMakeFiles/caffe.dir/solvers/rmsprop_solver.cpp.o
[ 64%] Building CXX object src/caffe/CMakeFiles/caffe.dir/solvers/sgd_solver.cpp.o
[ 65%] Building CXX object src/caffe/CMakeFiles/caffe.dir/syncedmem.cpp.o
[ 65%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/benchmark.cpp.o
[ 67%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/blocking_queue.cpp.o
[ 67%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/cudnn.cpp.o
[ 68%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/db.cpp.o
[ 68%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/db_leveldb.cpp.o
[ 70%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/db_lmdb.cpp.o
[ 70%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/hdf5.cpp.o
[ 71%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/im2col.cpp.o
[ 71%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/insert_splits.cpp.o
[ 73%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/io.cpp.o
[ 73%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/math_functions.cpp.o
[ 75%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/signal_handler.cpp.o
[ 75%] Building CXX object src/caffe/CMakeFiles/caffe.dir/util/upgrade_proto.cpp.o
[ 76%] Linking CXX shared library ../../lib/libcaffe.so
[ 76%] Built target caffe
Scanning dependencies of target device_query
[ 78%] Building CXX object tools/CMakeFiles/device_query.dir/device_query.cpp.o
Scanning dependencies of target convert_imageset
Scanning dependencies of target extract_features
[ 79%] Building CXX object tools/CMakeFiles/convert_imageset.dir/convert_imageset.cpp.o
[ 79%] Building CXX object tools/CMakeFiles/extract_features.dir/extract_features.cpp.o
[ 79%] Linking CXX executable device_query
Scanning dependencies of target finetune_net
[ 79%] Built target device_query
[ 79%] Building CXX object tools/CMakeFiles/finetune_net.dir/finetune_net.cpp.o
Scanning dependencies of target train_net
Scanning dependencies of target compute_image_mean
[ 79%] Building CXX object tools/CMakeFiles/compute_image_mean.dir/compute_image_mean.cpp.o
[ 79%] Building CXX object tools/CMakeFiles/train_net.dir/train_net.cpp.o
Scanning dependencies of target upgrade_net_proto_binary
Scanning dependencies of target net_speed_benchmark
[ 79%] Building CXX object tools/CMakeFiles/upgrade_net_proto_binary.dir/upgrade_net_proto_binary.cpp.o
[ 81%] Building CXX object tools/CMakeFiles/net_speed_benchmark.dir/net_speed_benchmark.cpp.o
Scanning dependencies of target test_net
[ 81%] Building CXX object tools/CMakeFiles/test_net.dir/test_net.cpp.o
[ 81%] Linking CXX executable convert_imageset
[ 81%] Built target convert_imageset
Scanning dependencies of target upgrade_net_proto_text
[ 81%] Building CXX object tools/CMakeFiles/upgrade_net_proto_text.dir/upgrade_net_proto_text.cpp.o
[ 81%] Linking CXX executable compute_image_mean
[ 81%] Built target compute_image_mean
Scanning dependencies of target upgrade_solver_proto_text
[ 81%] Building CXX object tools/CMakeFiles/upgrade_solver_proto_text.dir/upgrade_solver_proto_text.cpp.o
[ 82%] Linking CXX executable train_net
[ 84%] Linking CXX executable extract_features
[ 85%] Linking CXX executable finetune_net
[ 85%] Built target train_net
[ 85%] Built target extract_features
[ 85%] Built target finetune_net
Scanning dependencies of target convert_mnist_data
[ 87%] Building CXX object examples/CMakeFiles/convert_mnist_data.dir/mnist/convert_mnist_data.cpp.o
Scanning dependencies of target caffe.bin
Scanning dependencies of target classification
[ 89%] Linking CXX executable upgrade_net_proto_binary
[ 89%] Building CXX object tools/CMakeFiles/caffe.bin.dir/caffe.cpp.o
[ 89%] Building CXX object examples/CMakeFiles/classification.dir/cpp_classification/classification.cpp.o
[ 89%] Linking CXX executable net_speed_benchmark
[ 90%] Linking CXX executable test_net
[ 90%] Built target upgrade_net_proto_binary
Scanning dependencies of target convert_cifar_data
[ 92%] Building CXX object examples/CMakeFiles/convert_cifar_data.dir/cifar10/convert_cifar_data.cpp.o
[ 92%] Built target net_speed_benchmark
Scanning dependencies of target convert_mnist_siamese_data
[ 93%] Building CXX object examples/CMakeFiles/convert_mnist_siamese_data.dir/siamese/convert_mnist_siamese_data.cpp.o
[ 93%] Built target test_net
[ 95%] Linking CXX executable upgrade_net_proto_text
[ 95%] Linking CXX executable mnist/convert_mnist_data
[ 95%] Built target upgrade_net_proto_text
[ 95%] Built target convert_mnist_data
[ 96%] Linking CXX executable upgrade_solver_proto_text
[ 96%] Linking CXX executable cifar10/convert_cifar_data
[ 96%] Linking CXX executable siamese/convert_mnist_siamese_data
[ 96%] Built target upgrade_solver_proto_text
[ 96%] Built target convert_cifar_data
[ 96%] Built target convert_mnist_siamese_data
[ 98%] Linking CXX executable cpp_classification/classification
[ 98%] Built target classification
[100%] Linking CXX executable caffe
[100%] Built target caffe.bin
installing
install flags: SHELL=/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash install
[  1%] Built target proto
[ 76%] Built target caffe
[ 78%] Built target extract_features
[ 79%] Built target device_query
[ 81%] Built target convert_imageset
[ 82%] Built target test_net
[ 84%] Built target net_speed_benchmark
[ 84%] Built target compute_image_mean
[ 85%] Built target train_net
[ 87%] Built target finetune_net
[ 89%] Built target upgrade_net_proto_binary
[ 90%] Built target upgrade_net_proto_text
[ 92%] Built target upgrade_solver_proto_text
[ 93%] Built target caffe.bin
[ 95%] Built target classification
[ 96%] Built target convert_mnist_data
[ 98%] Built target convert_cifar_data
[100%] Built target convert_mnist_siamese_data
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/share/Caffe/CaffeConfig.cmake
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/share/Caffe/CaffeTargets.cmake
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/share/Caffe/CaffeTargets-release.cmake
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/test
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/test/test_gradient_check_util.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/test/test_caffe_main.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/benchmark.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/db_leveldb.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/cudnn.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/device_alternate.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/blocking_queue.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/mkl_alternate.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/db_lmdb.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/upgrade_proto.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/io.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/nccl.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/hdf5.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/gpu_util.cuh
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/im2col.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/insert_splits.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/format.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/rng.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/signal_handler.h
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/math_functions.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/util/db.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/filler.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/caffe.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layer_factory.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/solver_factory.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/solver.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/blob.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/euclidean_loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/reduction_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/argmax_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/base_data_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/concat_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/dummy_data_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/slice_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/sigmoid_cross_entropy_loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/elu_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/conv_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/bnll_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/relu_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/contrastive_loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/lstm_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_tanh_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/absval_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/split_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/spp_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/image_data_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/window_data_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/bias_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_softmax_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/tile_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/scale_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/hdf5_output_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/im2col_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/exp_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_conv_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/memory_data_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/inner_product_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/data_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/base_conv_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_pooling_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/accuracy_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/sigmoid_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/parameter_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_lcn_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/deconv_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/recurrent_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_lrn_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/flatten_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/softmax_loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/silence_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/multinomial_logistic_loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/input_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/mvn_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/prelu_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/batch_reindex_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_sigmoid_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/eltwise_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/neuron_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/power_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/rnn_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/infogain_loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/pooling_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/hdf5_data_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/log_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/embed_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/python_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/tanh_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/crop_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/hinge_loss_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/lrn_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/cudnn_relu_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/batch_norm_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/threshold_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/filter_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/softmax_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/reshape_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/layers/dropout_layer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/net.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/internal_thread.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/data_transformer.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/sgd_solvers.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/common.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/syncedmem.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/parallel.hpp
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/include/caffe/proto/caffe.pb.h
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib/libcaffe.so.1.0.0
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib/libcaffe.so.1.0.0" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib/libcaffe.so
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib/libproto.a
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/python/caffe/proto/caffe_pb2.py
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/python/caffe/proto/__init__.py
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/caffe
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/caffe" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/compute_image_mean
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/compute_image_mean" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_imageset
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_imageset" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/device_query
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/device_query" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/extract_features
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/extract_features" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/finetune_net
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/finetune_net" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/net_speed_benchmark
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/net_speed_benchmark" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/test_net
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/test_net" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/train_net
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/train_net" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/upgrade_net_proto_binary
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/upgrade_net_proto_binary" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/upgrade_net_proto_text
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/upgrade_net_proto_text" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/upgrade_solver_proto_text
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/upgrade_solver_proto_text" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_cifar_data
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_cifar_data" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/classification
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/classification" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_mnist_data
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_mnist_data" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
-- Installing: /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_mnist_siamese_data
-- Set runtime path of "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin/convert_mnist_siamese_data" to "/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib"
Moving /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/bin to /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin
rmdir: failed to remove '/nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0': Directory not empty
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/net_speed_benchmark
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/classification
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/convert_mnist_siamese_data
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/caffe
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/extract_features
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/convert_imageset
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/upgrade_net_proto_binary
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/train_net
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/finetune_net
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/upgrade_solver_proto_text
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/test_net
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/convert_cifar_data
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/compute_image_mean
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/upgrade_net_proto_text
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/convert_mnist_data
shrinking /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin/device_query
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin/bin
patching script interpreter paths in /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin
checking for references to /build/ in /nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0
shrinking /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib/libcaffe.so.1.0.0
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0/lib
patching script interpreter paths in /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0
checking for references to /build/ in /nix/store/jlz4qbjfb94bwyr7rs498m1x3lxmfbjc-caffe-1.0...
/nix/store/bpkhrxs132934d59dcqypambwfbn0300-caffe-1.0-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63191
