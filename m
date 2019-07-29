From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow: libcuda not discovered.
Date: Mon, 29 Jul 2019 15:13:28 +0000
Message-ID: <65515.c516034068@nixpkgs.nixlore.dev>
In-Reply-To: <65515@nixpkgs.nixlore.dev>
References: <65515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65515#issuecomment-516034068
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `lib/python3.7/site-packages/tensorflow/libtensorflow_framework.so.1` is not matched by the find, which only matches `*.so`, and doesn't get the `RUNPATH` set. See for yourself using `readelf -d`.

However, even if I run it with `LD_LIBRARY_PATH=/run/opengl-driver/lib ./gpu.py`, it fails later on due to failing to load `libcudart.so.10.0` (which I think is not from the driver but from cudatoolkit):
```
$ LD_LIBRARY_PATH=/run/opengl-driver/lib ./gpu.py    
2019-07-29 17:09:28.219361: I tensorflow/core/platform/cpu_feature_guard.cc:142] Your CPU supports instructions that this TensorFlow binary was not compiled to use: AVX2 FMA
2019-07-29 17:09:28.244423: I tensorflow/core/platform/profile_utils/cpu_utils.cc:94] CPU Frequency: 2808000000 Hz
2019-07-29 17:09:28.244957: I tensorflow/compiler/xla/service/service.cc:168] XLA service 0xe27d40 executing computations on platform Host. Devices:
2019-07-29 17:09:28.244995: I tensorflow/compiler/xla/service/service.cc:175]   StreamExecutor device (0): <undefined>, <undefined>
2019-07-29 17:09:28.246734: I tensorflow/stream_executor/platform/default/dso_loader.cc:42] Successfully opened dynamic library libcuda.so.1
2019-07-29 17:09:28.324738: I tensorflow/stream_executor/cuda/cuda_gpu_executor.cc:1005] successful NUMA node read from SysFS had negative value (-1), but there must be at least one NUMA node, so returning NUMA node zero
2019-07-29 17:09:28.325203: I tensorflow/compiler/xla/service/service.cc:168] XLA service 0x1dd87c0 executing computations on platform CUDA. Devices:
2019-07-29 17:09:28.325228: I tensorflow/compiler/xla/service/service.cc:175]   StreamExecutor device (0): GeForce GTX 1060, Compute Capability 6.1
2019-07-29 17:09:28.325381: I tensorflow/stream_executor/cuda/cuda_gpu_executor.cc:1005] successful NUMA node read from SysFS had negative value (-1), but there must be at least one NUMA node, so returning NUMA node zero
2019-07-29 17:09:28.325958: I tensorflow/core/common_runtime/gpu/gpu_device.cc:1640] Found device 0 with properties: 
name: GeForce GTX 1060 major: 6 minor: 1 memoryClockRate(GHz): 1.6705
pciBusID: 0000:01:00.0
2019-07-29 17:09:28.326019: I tensorflow/stream_executor/platform/default/dso_loader.cc:53] Could not dlopen library 'libcudart.so.10.0'; dlerror: libcudart.so.10.0: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /run/opengl-driver/lib
2019-07-29 17:09:28.326059: I tensorflow/stream_executor/platform/default/dso_loader.cc:53] Could not dlopen library 'libcublas.so.10.0'; dlerror: libcublas.so.10.0: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /run/opengl-driver/lib
2019-07-29 17:09:28.326078: I tensorflow/stream_executor/platform/default/dso_loader.cc:53] Could not dlopen library 'libcufft.so.10.0'; dlerror: libcufft.so.10.0: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /run/opengl-driver/lib
2019-07-29 17:09:28.326097: I tensorflow/stream_executor/platform/default/dso_loader.cc:53] Could not dlopen library 'libcurand.so.10.0'; dlerror: libcurand.so.10.0: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /run/opengl-driver/lib
2019-07-29 17:09:28.326117: I tensorflow/stream_executor/platform/default/dso_loader.cc:53] Could not dlopen library 'libcusolver.so.10.0'; dlerror: libcusolver.so.10.0: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /run/opengl-driver/lib
2019-07-29 17:09:28.326136: I tensorflow/stream_executor/platform/default/dso_loader.cc:53] Could not dlopen library 'libcusparse.so.10.0'; dlerror: libcusparse.so.10.0: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /run/opengl-driver/lib
2019-07-29 17:09:28.326156: I tensorflow/stream_executor/platform/default/dso_loader.cc:53] Could not dlopen library 'libcudnn.so.7'; dlerror: libcudnn.so.7: cannot open shared object file: No such file or directory; LD_LIBRARY_PATH: /run/opengl-driver/lib
2019-07-29 17:09:28.326164: W tensorflow/core/common_runtime/gpu/gpu_device.cc:1663] Cannot dlopen some GPU libraries. Skipping registering GPU devices...
2019-07-29 17:09:28.326178: I tensorflow/core/common_runtime/gpu/gpu_device.cc:1181] Device interconnect StreamExecutor with strength 1 edge matrix:
2019-07-29 17:09:28.326186: I tensorflow/core/common_runtime/gpu/gpu_device.cc:1187]      0 
2019-07-29 17:09:28.326193: I tensorflow/core/common_runtime/gpu/gpu_device.cc:1200] 0:   N 
False
```
Finally, I think that is wrong that the package directly refers to `nvidia-x11`. This will be a problem if the system is configured to use a different version of the driver instead of the default, such as one of the legacy drivers or a beta driver. It should be fixed to put `${addOpenGLRunpath.driverLink}/lib` into `RUNPATH` instead of `nvidia-x11`.
