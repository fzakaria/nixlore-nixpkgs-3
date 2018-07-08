From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Sun, 08 Jul 2018 08:25:18 +0000
Message-ID: <40689.c403271578@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-403271578
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to apply the python environment advice by @globin , without success. Basically, the problem starts when Bazel executes `create_python_api` with the following commad:
```
 (cd /home/grwlf/tmp/out/execroot/org_tensorflow && \
  exec env - \
    LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib \
    PATH=... \
    PYTHON_BIN_PATH=/nix/store/zrbzl421n5lsm84b6drwn08i10wwjbvj-python3-3.6.5-env/bin/python \
    PYTHON_LIB_PATH=/nix/store/zrbzl421n5lsm84b6drwn08i10wwjbvj-python3-3.6.5-env/lib/python3.6/site-packages \
    TF_DOWNLOAD_CLANG=0 \
    TF_NEED_CUDA=0 \
    TF_NEED_OPENCL_SYCL=0 \
  /nix/store/f2vw9r78fhaq15rcyvllzz2ayafd5n0z-bash/bin/bash -c '
    source external/bazel_tools/tools/genrule/genrule-setup.sh; 
    bazel-out/host/bin/tensorflow/tools/api/generator/create_python_api 
         bazel-out/k8-py3-opt/genfiles/tensorflow/tools/api/generator/api/__init__.py
         < lots of TF python files here >'
```
Internally, `create_python_api` sets up environment and launches `org_tensorflow/tensorflow/tools/api/generator/create_python_api.py`. During setting up, it seems to ignore `PYTHON_LIB_PATH` which does contain numpy, but reads `PYTHONPATH` which is cleared by bazel. I hoped that python interpreter obtained from `PYTHON_BIN_PATH` would remember numpy from its tree, but it is not the case. Later, `create_python_api.py` crashes with error
```
Traceback (most recent call last):
  File "/home/grwlf/tmp/out/execroot/org_tensorflow/bazel-out/host/bin/tensorflow/tools/api/generator/create_python_api.runfiles/org_tensorflow/tensorflow/tools/api/generator/create_python_api.py", line 26, in <module>
    from tensorflow.python.util import tf_decorator
  File "/home/grwlf/tmp/out/execroot/org_tensorflow/bazel-out/host/bin/tensorflow/tools/api/generator/create_python_api.runfiles/org_tensorflow/tensorflow/python/__init__.py", line 47, in <module>
    import numpy as np
ModuleNotFoundError: No module named 'numpy'
```
At the moment, the expected origin of numpy is not clear for me. Should TF already have its own version of numpy, or is it the build environment which must provide it? If so, how one should do it, having the environment cleanup made by bazel?
