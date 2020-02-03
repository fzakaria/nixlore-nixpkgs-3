From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Mon, 03 Feb 2020 19:57:26 +0000
Message-ID: <75827.c581590416@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-581590416
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86 Ubuntu with Cuda support, the package builds but is broken:
```
$ nix-shell -I nixpkgs=~/nixpkgs -p 'python3.withPackages (ps: with ps; [ pytorch ])' --pure --run 'python3 "import torch"'
...
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/3mkr7x854wslwpdl0zv9kg4k1k8icirc-python3-3.7.5-env/lib/python3.7/site-packages/torch/__init__.py", line 81, in <module>
    from torch._C import *
ImportError: /nix/store/3mkr7x854wslwpdl0zv9kg4k1k8icirc-python3-3.7.5-env/lib/python3.7/site-packages/torch/lib/libtorch_python.so: undefined symbol: _ZN5torch4cuda4nccl6detail16throw_nccl_errorE12ncclResult_t
```
Possibly setting `USE_SYSTEM_NCCL=true` doesn't work with the current NCCL/Pytorch.

Seems fine without Cuda but didn't run the test suite.
