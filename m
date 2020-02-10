From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing pip in virtual env when using venv module from python3.withPackages
Date: Mon, 10 Feb 2020 12:14:22 +0000
Message-ID: <79702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79702
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building a **nixos** python environment with `python3.withPackages` and then creating a virtual environment with `python -m venv` does not install `pip`.

**To Reproduce**

Given the below `default.nix`
```nix
with import (
  builtins.fetchTarball {
    name = "nixos-unstable-2020-02-10";
    url = "https://releases.nixos.org/nixos/unstable/nixos-20.03pre212208.8130f3c1c2b/nixexprs.tar.xz";
    sha256 = "1a0i89rdpxc5fs17z2rradalf814gpyz0daw2qyk67l4dkmyxj2s";
  }) {};

  (pkgs.python37.withPackages (ps: with ps;
  [
    pip
    wheel
    setuptools
  ])).env
```
1. create a directory (e.g. `~/delme`)
2. copy the above `default.nix` in there
3. run `nix-shell`
4. verify that everything has been installed (`python`, `pip`, etc)
5. run `python -m venv venv`
6. inspect `venv/bin`: `pip` is missing and `python` is actually a nix-shell script
```
$ cd ~/delme
$ nix-shell
these derivations will be built:
  /nix/store/99jscyzj3i1vx6dbf1hnirp86ixyis2h-python3-3.7.6-env.drv
building '/nix/store/99jscyzj3i1vx6dbf1hnirp86ixyis2h-python3-3.7.6-env.drv'...
created 255 symlinks in user environment

[nix-shell:~/delme]$ type python
python is /nix/store/nkw3mqknggfw4b4zipqkxw3hkvdsfa9x-python3-3.7.6-env/bin/python

[nix-shell:~/delme]$ type pip
pip is /nix/store/nkw3mqknggfw4b4zipqkxw3hkvdsfa9x-python3-3.7.6-env/bin/pip

[nix-shell:~/delme]$ python --version
Python 3.7.6

[nix-shell:~/delme]$ python -m venv venv

[nix-shell:~/delme]$ ls venv/bin/
activate  activate.csh  activate.fish  python  python3  python3.7

[nix-shell:~/delme]$ file venv/bin/python*
venv/bin/python:    symbolic link to python3.7
venv/bin/python3:   symbolic link to python3.7
venv/bin/python3.7: symbolic link to /nix/store/nkw3mqknggfw4b4zipqkxw3hkvdsfa9x-python3-3.7.6-env/bin/python3.7

[nix-shell:~/delme]$ head venv/bin/python
#! /nix/store/715fljdrspphbdk255r729zxp4w7lcgk-bash-4.4-p23/bin/bash -e
export NIX_PYTHONEXECUTABLE='/nix/store/nkw3mqknggfw4b4zipqkxw3hkvdsfa9x-python3-3.7.6-env/bin/python3.7'
export NIX_PYTHONPATH='/nix/store/nkw3mqknggfw4b4zipqkxw3hkvdsfa9x-python3-3.7.6-env/lib/python3.7/site-packages'
export PYTHONNOUSERSITE='true'
exec "/nix/store/dkm6jsa0apc7vlpdkslpvsxw1qr7kxh2-python3-3.7.6/bin/python3.7"  "$@"
```
**Expected behavior**
A virtual environment with `pip` in it is created.

**Additional context**
- When the virtual environment is activated, it picks up the top level `pip` executable, so running `pip install <package>` results in an attempt to install in the nix store (which of course fails)
- The issue is **not** present when using just the `python3` attribute:
  * `nix-shell -p python37
  * `python -m venv venv`
  * `ls venv/bin`: `pip` is present and works as expected when the virtual env is activated
- Seems similar to #66366 but not quite the same.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.101-hardened, NixOS, 19.09.2036.c49da6435f3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2036.c49da6435f3"`
 - channels(user): `"unstable-20.03pre212208.8130f3c1c2b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [python3, python37]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79702
