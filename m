From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytorch-1.1.0
Date: Thu, 13 Jun 2019 08:44:44 +0000
Message-ID: <63073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63073
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I'm trying to build pytorch-1.1.0 on NixOS 19.03 and unstable but it fails. Any idea ?
@teh @thoughtpolice

nix config: https://github.com/juliendehos/nixpkgs/commit/db04f3e9269251e4979ce230beddfb3abe27450c

full log: https://gist.github.com/juliendehos/25653c6286001007e52ebbed466fbfab

partial log:
```
Building wheel torch-1.1.0
-- Building version 1.1.0
['cmake',
 '-DBUILDING_WITH_TORCH_LIBS=ON',
 '-DBUILD_BINARY=False',
 '-DBUILD_CAFFE2_OPS=True',
 '-DBUILD_PYTHON=True',
 '-DBUILD_SHARED_LIBS=ON',
 '-DBUILD_TEST=True',
 '-DBUILD_TORCH=ON',
 '-DCAFFE2_STATIC_LINK_CUDA=False',
 '-DCMAKE_BUILD_TYPE=Release',
 '-DCMAKE_CXX_FLAGS= ',
 '-DCMAKE_C_FLAGS= ',
 '-DCMAKE_EXE_LINKER_FLAGS=',
 '-DCMAKE_INSTALL_PREFIX=/build/source/torch',
 '-DCMAKE_PREFIX_PATH=/nix/store/7yw89ki05nsw4kz05hqnqccnk6m3wpam-openblas-0.3.6:/nix/store/ars3pcklw0gan1hvjz9a07bgysfjb66v-numactl-2.0.12:/nix/store/szxc9q0vbzfixbgmwwb99dasf1j8065x-python3.7-bootstrapped-pip-19.0.3:/nix/store/wvwmzd5ab015276vvnif907aqgjnc80l-python3.7-cffi-1.12.3-dev:/nix/store/pyx1bq09y1bdhwili4anwgcizvmyj51j-libffi-3.2.1-dev:/nix/store/kwl4klw1a0mqgarxqa8bq25kf7i6c5k9-libffi-3.2.1:/nix/store/js4lkkp5725vd0nasrqj8vdc5qx3c7zn-python3.7-pycparser-2.19:/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3:/nix/store/zhhnxn9np7ly8gdycldvkdkzc7sgkjrq-python3.7-setuptools-41.0.1:/nix/store/zhhnxn9np7ly8gdycldvkdkzc7sgkjrq-python3.7-setuptools-41.0.1:/nix/store/x7qqhwj2jx30bvcy0lif47wa97kfzqgb-python3.7-cffi-1.12.3:/nix/store/gch9w32080lpnxixcabmwnl1gdrkz6n3-python3.7-numpy-1.16.3:/nix/store/z4rbwzhmws8ds2dca4diwvncw0qf4113-python3.7-PyYAML-5.1',
 '-DCMAKE_SHARED_LINKER_FLAGS=',
 '-DINSTALL_TEST=True',
 '-DNCCL_EXTERNAL=False',
 '-DNUMPY_INCLUDE_DIR=/nix/store/gch9w32080lpnxixcabmwnl1gdrkz6n3-python3.7-numpy-1.16.3/lib/python3.7/site-packages/numpy/core/include',
 '-DONNX_ML=False',
 '-DONNX_NAMESPACE=onnx_torch',
 '-DPYTHON_EXECUTABLE=/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/bin/python3.7',
 '-DPYTHON_INCLUDE_DIR=/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/include/python3.7m',
 '-DPYTHON_LIBRARY=/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/lib/libpython3.7m.so.1.0',
 '-DTHD_SO_VERSION=1',
 '-DTORCH_BUILD_VERSION=1.1.0',
 '-DUSE_CUDA=False',
 '-DUSE_DISTRIBUTED=True',
 '-DUSE_FBGEMM=True',
 '-DUSE_FFMPEG=False',
 '-DUSE_LEVELDB=False',
 '-DUSE_LMDB=False',
 '-DUSE_MKLDNN=True',
 '-DUSE_NCCL=False',
 '-DUSE_NNPACK=True',
 '-DUSE_NUMPY=True',
 '-DUSE_OPENCV=False',
 '-DUSE_QNNPACK=True',
 '-DUSE_ROCM=False',
 '-DUSE_SYSTEM_EIGEN_INSTALL=OFF',
 '-DUSE_SYSTEM_NCCL=False',
 '-DUSE_TENSORRT=False',
 '-DMKLDNN_ENABLE_CONCURRENT_EXEC=ON',
 '/build/source']
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 725, in <module>
    build_deps()
  File "setup.py", line 285, in build_deps
    build_dir='build')
  File "/build/source/tools/build_pytorch_libs.py", line 259, in build_caffe2
    my_env)
  File "/build/source/tools/build_pytorch_libs.py", line 239, in run_cmake
    check_call(cmake_args, cwd=build_dir, env=my_env)
  File "/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/lib/python3.7/subprocess.py", line 347, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['cmake', '-DBUILDING_WITH_TORCH_LIBS=ON', '-DBUILD_BINARY=False', '-DBUILD_CAFFE2_OPS=True', '-DBUILD_PYTHON=True', '-DBUILD_SHARED_LIBS=ON', '-DBUILD_TEST=True', '-DBUILD_TORCH=ON', '-DCAFFE2_STATIC_LINK_CUDA=False', '-DCMAKE_BUILD_TYPE=Release', '-DCMAKE_CXX_FLAGS= ', '-DCMAKE_C_FLAGS= ', '-DCMAKE_EXE_LINKER_FLAGS=', '-DCMAKE_INSTALL_PREFIX=/build/source/torch', '-DCMAKE_PREFIX_PATH=/nix/store/7yw89ki05nsw4kz05hqnqccnk6m3wpam-openblas-0.3.6:/nix/store/ars3pcklw0gan1hvjz9a07bgysfjb66v-numactl-2.0.12:/nix/store/szxc9q0vbzfixbgmwwb99dasf1j8065x-python3.7-bootstrapped-pip-19.0.3:/nix/store/wvwmzd5ab015276vvnif907aqgjnc80l-python3.7-cffi-1.12.3-dev:/nix/store/pyx1bq09y1bdhwili4anwgcizvmyj51j-libffi-3.2.1-dev:/nix/store/kwl4klw1a0mqgarxqa8bq25kf7i6c5k9-libffi-3.2.1:/nix/store/js4lkkp5725vd0nasrqj8vdc5qx3c7zn-python3.7-pycparser-2.19:/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3:/nix/store/zhhnxn9np7ly8gdycldvkdkzc7sgkjrq-python3.7-setuptools-41.0.1:/nix/store/zhhnxn9np7ly8gdycldvkdkzc7sgkjrq-python3.7-setuptools-41.0.1:/nix/store/x7qqhwj2jx30bvcy0lif47wa97kfzqgb-python3.7-cffi-1.12.3:/nix/store/gch9w32080lpnxixcabmwnl1gdrkz6n3-python3.7-numpy-1.16.3:/nix/store/z4rbwzhmws8ds2dca4diwvncw0qf4113-python3.7-PyYAML-5.1', '-DCMAKE_SHARED_LINKER_FLAGS=', '-DINSTALL_TEST=True', '-DNCCL_EXTERNAL=False', '-DNUMPY_INCLUDE_DIR=/nix/store/gch9w32080lpnxixcabmwnl1gdrkz6n3-python3.7-numpy-1.16.3/lib/python3.7/site-packages/numpy/core/include', '-DONNX_ML=False', '-DONNX_NAMESPACE=onnx_torch', '-DPYTHON_EXECUTABLE=/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/bin/python3.7', '-DPYTHON_INCLUDE_DIR=/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/include/python3.7m', '-DPYTHON_LIBRARY=/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/lib/libpython3.7m.so.1.0', '-DTHD_SO_VERSION=1', '-DTORCH_BUILD_VERSION=1.1.0', '-DUSE_CUDA=False', '-DUSE_DISTRIBUTED=True', '-DUSE_FBGEMM=True', '-DUSE_FFMPEG=False', '-DUSE_LEVELDB=False', '-DUSE_LMDB=False', '-DUSE_MKLDNN=True', '-DUSE_NCCL=False', '-DUSE_NNPACK=True', '-DUSE_NUMPY=True', '-DUSE_OPENCV=False', '-DUSE_QNNPACK=True', '-DUSE_ROCM=False', '-DUSE_SYSTEM_EIGEN_INSTALL=OFF', '-DUSE_SYSTEM_NCCL=False', '-DUSE_TENSORRT=False', '-DMKLDNN_ENABLE_CONCURRENT_EXEC=ON', '/build/source']' returned non-zero exit status 1.
builder for '/nix/store/0j949x31b7fg26m8kbqar4ynl54qq5b1-python3.7-pytorch-1.1.0.drv' failed with exit code 1
error: build of '/nix/store/0j949x31b7fg26m8kbqar4ynl54qq5b1-python3.7-pytorch-1.1.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63073
