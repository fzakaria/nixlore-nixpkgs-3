From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot depend on pytorch + CUDA in sandboxed build
Date: Mon, 15 Apr 2019 08:49:01 +0000
Message-ID: <51671.c483164387@nixpkgs.nixlore.dev>
In-Reply-To: <51671@nixpkgs.nixlore.dev>
References: <51671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51671#issuecomment-483164387
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to work on cac756d3703cf727d9a2b4753fb5d6281ae38c96 (though it does build):
```
> nix run -I nixpkgs=. "(with import <nixpkgs> {}; python3.withPackages (ps: with ps; [ pytorchWithCuda ]))" --command python3

Python 3.7.2 (default, Dec 24 2018, 03:41:55) 
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.tensor([1, 2, 3]).to("cuda")
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/0qap1cpnl1i426za43wbmpmg1zgyypvj-python3-3.7.2-env/lib/python3.7/site-packages/torch/cuda/__init__.py", line 161, in _lazy_init
    _check_driver()
  File "/nix/store/0qap1cpnl1i426za43wbmpmg1zgyypvj-python3-3.7.2-env/lib/python3.7/site-packages/torch/cuda/__init__.py", line 75, in _check_driver
    raise AssertionError("Torch not compiled with CUDA enabled")
AssertionError: Torch not compiled with CUDA enabled
```
I have CUDA:
```
> nvidia-smi
Mon Apr 15 09:47:33 2019       
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 415.27       Driver Version: 415.27       CUDA Version: 10.0     |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|===============================+======================+======================|
|   0  GeForce GTX 108...  Off  | 00000000:01:00.0 Off |                  N/A |
| 28%   23C    P5    15W / 250W |      0MiB / 11178MiB |      0%      Default |
+-------------------------------+----------------------+----------------------+
                                                                               
+-----------------------------------------------------------------------------+
| Processes:                                                       GPU Memory |
|  GPU       PID   Type   Process name                             Usage      |
|=============================================================================|
|  No running processes found                                                 |
+-----------------------------------------------------------------------------+
```
