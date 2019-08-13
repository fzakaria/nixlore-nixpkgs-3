From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Tue, 13 Aug 2019 18:53:38 +0000
Message-ID: <66311.c520962434@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-520962434
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now getting this error trying to build tensorflow-gpu:
```
patching sources
applying patch /nix/store/gaw6r3fclx1icvfmyndbxcvk8dbj3hgs-no-saved-proto.patch
patching file tensorflow/cc/saved_model/BUILD
Hunk #1 succeeded at 50 (offset 1 line).
applying patch /nix/store/wjksbxyzb9lwlsm3aziqvjsvvwnaafd3-system-jsoncpp.patch
patching file third_party/systemlibs/jsoncpp.BUILD
applying patch /nix/store/5kxyvwnxy0s2hi6i9fq34ghmhpah0d7d-fix-compile-with-cuda-and-mpi.patch
patching file tensorflow/contrib/mpi_collectives/kernels/ring.cu.cc
applying patch /nix/store/bszqhrxv1yig2b4rayn6rrpp875kxxjj-bazel-0.27.patch
patching file configure.py
Hunk #1 succeeded at 234 (offset -2 lines).
configuring
patching script interpreter paths in configure
configure: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash"
FATAL: $USER is not set, and unable to look up name of current user: (error: 0): Success
Traceback (most recent call last):
  File "./configure.py", line 1573, in <module>
    main()
  File "./configure.py", line 1388, in main
    current_bazel_version = check_bazel_version('0.24.1', '0.25.2')
  File "./configure.py", line 471, in check_bazel_version
    ['bazel', '--batch', '--bazelrc=/dev/null', 'version'])
  File "./configure.py", line 154, in run_shell
    output = subprocess.check_output(cmd)
  File "/nix/store/w7gsq8v86hni4ynaqgwwlnlny115ylng-python3-3.7.4/lib/python3.7/subprocess.py", line 395, in check_output
    **kwargs).stdout
  File "/nix/store/w7gsq8v86hni4ynaqgwwlnlny115ylng-python3-3.7.4/lib/python3.7/subprocess.py", line 487, in run
    output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['bazel', '--batch', '--bazelrc=/dev/null', 'version']' returned non-zero exit status 36.
builder for '/nix/store/yf7322sa4wxhy976q46n044wsnkdxgpw-tensorflow-gpu-1.14.0-deps.drv' failed with exit code 1
cannot build derivation '/nix/store/86w677irmamj65hncqj9sq49yzvs6zs4-tensorflow-gpu-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/in6n033r0myhczclkk0vhbjlxvb2akz3-python3.7-tensorflow-gpu-1.14.0.drv': 1 dependencies couldn't be built
```
```
