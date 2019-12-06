From: "nuance" <nuance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pytorch doesn't detect cuda 10-supported card
Date: Fri, 06 Dec 2019 04:32:56 +0000
Message-ID: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079
X-GitHub-Login: nuance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a RTX 2080 ti, which I need cuda 10.0 to use. I can see the card via nvidia-smi etc., but I can't convince pytorch to think it's available via `nix-shell`

**To Reproduce**
Steps to reproduce the behavior:

test_cuda.py:
```
#!/usr/bin/env nix-shell
#!nix-shell pytorch-cuda10.nix -i python3

import torch
print("Cuda: {}".format(torch.cuda.is_available()))
```
pytorch_cuda10.nix
```
with import <nixpkgs> {};

let
  unstable = import <unstable> { config.allowUnfree = true; };
in
(let
  python = let
    packageOverrides = self: super: {
      pytorch = super.pytorch.override {
        cudaSupport = true;
        cudatoolkit = unstable.cudatoolkit_10;
        cudnn = unstable.cudnn_cudatoolkit_10;
        magma = unstable.magma;
      };
    };
  in unstable.python3.override {inherit packageOverrides; self = python;};

in python.withPackages(ps: [ps.pytorch])).env
```
**Expected behavior**

I expect `./test_cuda.py` to print `Cuda: True`, but it, instead, prints `Cuda: False`

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.14, NixOS, 19.09.1476.72a2ced2523 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1498.0322870203c, unstable-20.03pre204199.3140fa89c51"`
 - channels(matt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75079
