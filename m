From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot depend on pytorch + CUDA in sandboxed build
Date: Fri, 07 Dec 2018 18:04:23 +0000
Message-ID: <51671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51671
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sandboxed builds cannot depend on pytorch + CUDA, or their build fails with:

```
    from torch._C import *
ImportError: /nix/store/qbphwmip0jymg66csbm322i63xx10azd-python3.7-pytorch-0.4.1/lib/python3.7/site-packages/torch/_C.cpython-37m-x86_64-linux-gnu.so: undefined symbol: nvrtcGetProgramLogSize

```

### Steps to reproduce

`default.nix`:

```
let
  overlay = self: super: {
    python3 = super.python3.override {
      packageOverrides = self: super: {
        hello = super.callPackage ./hello.nix {};
      };
    };
  };

  pkgs = import ~/Documents/code/nixpkgs {
    overlays = [ overlay ];
    config = { allowUnfree = true; cudaSupport = true; };
  };

in pkgs.python3.pkgs.hello
```

`setup.py`:

```
from setuptools import setup

setup(
    name="hello",
    install_requires=["torch"],
)
```

`hello.nix`:
```
{ buildPythonPackage, pytest, pytorch, cudatoolkit, tree }:

buildPythonPackage {
  name = "hello";
  src = ./.;

  buildInputs = [ tree ];
  propagatedBuildInputs = [ pytorch cudatoolkit ];
  checkInputs = [ pytest ];
  doCheck = true;
  checkPhase = ''
    python3 -c "import torch"
  '';
}
```

In this folder, running `nix-shell --command 'python3 -c "import torch"'` is OK, but `nix build` gives the error described above.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(kai): `""`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51671
