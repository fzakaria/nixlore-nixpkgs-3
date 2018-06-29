From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Fri, 29 Jun 2018 12:24:55 +0000
Message-ID: <40689.c401338632@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-401338632
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck for now. New error is about numpy. Tensorflow passes `PYTHON_LIB_PATH` variable pointing to location which doesn't contain numpy (note, I am using nix-shell). This variable unfortunately doesn't support PATH-style colon-separation, so it is unclear how to pass both python core and numpy.
```
 (cd /run/user/1048/.cache/bazel/_bazel_mironov/ca2d6ccbae40c057e3bf9480a539f8c0/execroot/org_tensorflow && \
  exec env - \
    PATH=... \
    PYTHON_BIN_PATH=/nix/store/ql9052zdcpx0a74d5g85d2qrnjw0hxmz-python3-3.6.5/bin/python3.6m \
    PYTHON_LIB_PATH=/run/user/1048/site-packages \
    TF_DOWNLOAD_CLANG=0 \
    TF_NEED_CUDA=0 \
    TF_NEED_OPENCL_SYCL=0 \
  /nix/store/f2vw9r78fhaq15rcyvllzz2ayafd5n0z-bash/bin/bash ...

...

  File "/run/user/1048/.cache/bazel/_bazel_mironov/ca2d6ccbae40c057e3bf9480a539f8c0/execroot/org_tensorflow/bazel-out/host/bin/tensorflow/tools/api/generator/create_python_api.runfiles/org_tensorflow/tensorflow/python/__init__.py", line 47, in <module>
    import numpy as np
ModuleNotFoundError: No module named 'numpy'
```
