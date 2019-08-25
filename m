From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytorchWithCuda fails to run
Date: Sun, 25 Aug 2019 23:48:46 +0000
Message-ID: <67468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67468
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Build a python environment with
```
with import <nixpkgs> {};

python3.withPackages (ps: with ps; [ pytorchWithCuda])
```
**To Reproduce**
Steps to reproduce the behavior:
1. Run result/bin/python test.py, where test.py is
```
import torch
```
**Expected behavior**
Pytorch should import and be usable
instead output is
```
 % ./result/bin/python3.7 test.py 
Traceback (most recent call last):
  File "test.py", line 1, in <module>
    import torch
  File "/nix/store/kj6nlr3nl329ndz3b6f0f2kq503zp9d9-python3-3.7.4-env/lib/python3.7/site-packages/torch/__init__.py", line 84, in <module>
    from torch._C import *
ImportError: /nix/store/kj6nlr3nl329ndz3b6f0f2kq503zp9d9-python3-3.7.4-env/lib/python3.7/site-packages/torch/lib/libtorch.so.1: undefined symbol: nvrtcGetProgramLogSize
```
**Screenshots**

**Additional context**
I have a nvidia 1060 gpu and the nvidia drivers installed

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 % nix run nixpkgs.nix-info -c nix-info -m          ~/brood/src/codeml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.9, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(colin): `""`
 - channels(root): `"nixos-19.09pre190479.765a71f1502"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pytorchWithCuda
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67468
