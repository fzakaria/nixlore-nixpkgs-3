From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pathlib2: not available for python3
Date: Mon, 15 Oct 2018 17:54:23 +0000
Message-ID: <48475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48475
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Nix package is not available for python 3.
```
[davidak@ethmoid:~]$ nix run nixpkgs.python3Packages.pathlib2
error: expression does not evaluate to a derivation (or a set or list of those)
```
That's strange because python 3.5 is mentioned in the expression.

https://github.com/NixOS/nixpkgs/blob/release-18.09/pkgs/development/python-modules/pathlib2/default.nix

Also the python package is available for python 3: https://pypi.org/project/pathlib2/

This leads to the error that pytest fails to build on python 3.5 (3.6 works fine).
```
[davidak@ethmoid:~]$ nix run nixpkgs.python35Packages.pytest
builder for '/nix/store/zx3bpmfdip6dnhahm1apvji6bjvph2f8-python3.5-pytest-3.7.4.drv' failed with exit code 1; last 10 log lines:
  Requirement already satisfied: pluggy>=0.7 in /nix/store/h596ckbnpg81b6gnzvxvnnj2qp91wzr1-python3.5-pluggy-0.7.1/lib/python3.5/site-packages (from pytest==3.7.4) (0.7.1)
  Requirement already satisfied: py>=1.5.0 in /nix/store/pdn83xrrrm0i11fw50274h6zw7ydkki2-python3.5-py-1.5.4/lib/python3.5/site-packages (from pytest==3.7.4) (1.5.4)
  Requirement already satisfied: atomicwrites>=1.0 in /nix/store/ljyxazwbqmhj9m2nixfagkf5y7161yfa-python3.5-atomicwrites-1.1.5/lib/python3.5/site-packages (from pytest==3.7.4) (1.1.5)
  Requirement already satisfied: six>=1.10.0 in /nix/store/hl5j9x1276190cafi7kkvamplqkrwvrg-python3.5-six-1.11.0/lib/python3.5/site-packages (from pytest==3.7.4) (1.11.0)
  Requirement already satisfied: attrs>=17.4.0 in /nix/store/dpfc23gk49cx46pixq7k2r9ykrdqilk4-python3.5-attrs-18.1.0/lib/python3.5/site-packages (from pytest==3.7.4) (18.1.0)
  Requirement already satisfied: more-itertools>=4.0.0 in /nix/store/qgkla34s0wikyj4s50zfb4fji0ymsxny-python3.5-more-itertools-4.3.0/lib/python3.5/site-packages (from pytest==3.7.4) (4.3.0)
  Requirement already satisfied: setuptools in /nix/store/2ipk9qwc96chhkx4d49w2zynwpmjmrp0-python3.5-bootstrapped-pip-18.0/lib/python3.5/site-packages (from pytest==3.7.4) (40.2.0)
  Collecting pathlib2>=2.2.0; python_version < "3.6" (from pytest==3.7.4)
    Could not find a version that satisfies the requirement pathlib2>=2.2.0; python_version < "3.6" (from pytest==3.7.4) (from versions: )
  No matching distribution found for pathlib2>=2.2.0; python_version < "3.6" (from pytest==3.7.4)
[0 built (1 failed)]
error: build of '/nix/store/zx3bpmfdip6dnhahm1apvji6bjvph2f8-python3.5-pytest-3.7.4.drv' failed
```
### Steps to reproduce
```
nix run nixpkgs.python3Packages.pathlib2
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.892.c06f5302f63 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.892.c06f5302f63, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48475
