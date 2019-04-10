From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python package build input executables not in PATH in development mode shell
Date: Wed, 10 Apr 2019 09:11:51 +0000
Message-ID: <59257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59257
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Executables of build inputs aren't available in "development mode" nix shell for a Python package.

### Steps to reproduce

I have a directory with the following two files only:

`setup.py`:
```python
if __name__ == "__main__":
    from setuptools import setup, find_packages
    setup(
        packages = find_packages(),
        name     = "test",
        version  = "0.0.0",
    )
```
`shell.nix`:
```nix
let
  pkgs = import <nixpkgs> {};
in pkgs.python3Packages.buildPythonPackage rec {
  pname = "test";
  version = "0.0.0";
  src = ./.;
  propagatedBuildInputs = with pkgs.python3Packages; [ jupyterhub pkgs.wget ];
  doCheck = false;
}
```
I then run `nix-shell --pure` in this directory. In the nix shell, I have neither `jupyterhub` executable nor `wget` executable in PATH.
I wrote `shell.nix` according to these instructions:

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#development-mode

The package indeed seems to be installed as `pip install -e` I suppose, but the executables of the build inputs aren't in `PATH` in that shell.

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.33, NixOS, 19.09pre174426.acbdaa569f4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59257
