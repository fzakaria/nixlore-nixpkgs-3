From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytorchWithCuda does not install with CUDA
Date: Wed, 25 Sep 2019 17:51:57 +0000
Message-ID: <69424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69424
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When installing pytorch with cuda using `python.withPackages (p: with p; [ pytorchWithCuda ])`
I actually can't use pytorch with cuda
```python
>> import torch
>> torch.cuda.is_available()
False
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixos.python37Packages.pytorchWithCuda`
2. `python -c "import torch; print(torch.cuda.is_available())"`

**Expected behavior**
The python snippet should return True.

**Additional context**

nvidia-smi works fine.

On compilation i can see:
```
--   CMAKE_PREFIX_PATH     : /nix/store/cqdzxmf7dh4gz8n835p0xbx4zsfwgsxq-openblas-0.3.5:/nix/store/rml2wzx4yg7ibxk319dmqx7nsxd2bs4n-cudatoolkit-9.2.148.1-unsplit:/nix/store/dp1sivgbbskracywdblq52s1009q5ndv-cudatoolkit-9.2.148.1-lib:/nix/store/vg3w0kwigdn6r98narjrbwx9nk1hhhab-cudatoolkit-9.2-cudnn-7.2.1:/nix/store/ss2iqbj33xjmrng0a9ikqd4dji5c94bc-cudatoolkit-9.2.148.1:/nix/store/fl41dyb29hwgwg415l93yr94rppmb8lz-numactl-2.0.12:/nix/store/ws7zbv7xhdasdnhki1gqgp3l3cw2xd3j-python3.7-bootstrapped-pip-19.0.3:/nix/store/x9qhdlclpkq7sh57fwzva7npkb84y3g5-python3.7-cffi-1.12.1-dev:/nix/store/7qcr7gs35mlmpqd9f35w5fy8nwx5w0g5-libffi-3.2.1-dev:/nix/store/a0rz4s781sw9gfi2hvncw577ahh74x3r-libffi-3.2.1:/nix/store/9da2hplbdp9jrwn7331hf63w71cmrmc7-python3.7-pycparser-2.19:/nix/store/96p42644i76jqgdkxjgyl3f0c8n8k16j-python3-3.7.4:/nix/store/dvzig77cx97rdxn5i2pdmyblm8f6pf7d-python3.7-setuptools-40.8.0:/nix/store/dvzig77cx97rdxn5i2pdmyblm8f6pf7d-python3.7-setuptools-40.8.0:/nix/store/kn3nnz5fjy460jga9m1p20q6bpxpkwm6-python3.7-cffi-1.12.1:/nix/store/yp1699bckyw2chqr24lcs24lainrpiay-python3.7-numpy-1.16.1:/nix/store/azhay53hn57r174aqb0sbh8cky2k4frb-python3.7-PyYAML-3.13:/nix/store/rk0jndiqcpvp5vq8r05mpnas08mc78wl-libyaml-0.2.1;/nix/store/96p42644i76jqgdkxjgyl3f0c8n8k16j-python3-3.7.4/lib/python3.7/site-packages

...

-- Found gcc >=5 and CUDA <= 7.5, adding workaround C++ flags
-- Could not find CUDA with FP16 support, compiling without torch.CudaHalfTensor

...

disabling CUDA because NOT USE_CUDA is set
-- CuDNN not found. Compiling without CuDNN support
```
**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m                                                                                                                                         [19:50:55]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.03.173426.541d9cce8af (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(arsleust): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python37Packages.pytorchWithCuda
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69424
