From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.09] pytest fails to build with "AttributeError: 'str' object has no attribute 'pattern'"
Date: Thu, 16 Apr 2020 17:13:47 +0000
Message-ID: <85386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85386
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On NixOS 19.09 `pytest` fails to build for Python 3.8:
```
builder for '/nix/store/1myhk8qhir2sixhf7qjmz1jxa3356l35-python3.8-pytest-5.1.0.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/pjkcc85lg6zdrpvbkd2biwd0mp7ha4ym-python3.8-importlib-metadata-0.18/lib/python3.8/site-packages/importlib_metadata/__init__.py", line 438, in version
      return distribution(package).version
    File "/nix/store/pjkcc85lg6zdrpvbkd2biwd0mp7ha4ym-python3.8-importlib-metadata-0.18/lib/python3.8/site-packages/importlib_metadata/__init__.py", line 411, in distribution
      return Distribution.from_name(package)
    File "/nix/store/pjkcc85lg6zdrpvbkd2biwd0mp7ha4ym-python3.8-importlib-metadata-0.18/lib/python3.8/site-packages/importlib_metadata/__init__.py", line 179, in from_name
      dists = resolver(name)
    File "<frozen importlib._bootstrap_external>", line 1382, in find_distributions
    File "/nix/store/88s958gny3il3zn1xy4pkpm1pxw57sx0-python3-3.8.0/lib/python3.8/importlib/metadata.py", line 379, in find_distributions
      found = cls._search_paths(context.pattern, context.path)
  AttributeError: 'str' object has no attribute 'pattern'
[0 built (1 failed)]
error: build of '/nix/store/1myhk8qhir2sixhf7qjmz1jxa3356l35-python3.8-pytest-5.1.0.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. ```bash
   nix build -f channel:nixos-19.09 python38Packages.pytest
   ```
**Expected behavior**
Package can be built.

**Screenshots**

n/a

**Additional context**

- also occurs when running `nix-shell` in a directory with the following `shell.nix`

   shell.nix```nix
   { pkgs ? import <nixpkgs> { } }:
   pkgs.mkShell {
     inputsFrom = with pkgs; [ ];
     buildInputs = with pkgs;
       let pythonWithPackages = python38.withPackages (ps: with ps; [ pytest ]);
       in [ pythonWithPackages ];
   }
   ```
- Python 3.7 (`python3Packages.pytest`) is not affected
- `channel:nixos-20.03` and `channel:nixos-unstable` are not affected

**Notify maintainers**

- @domenkozar
- @lovek323
- @madjar
- @lsix

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.115, NixOS, 19.09.2407.b67bc34d4e3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2407.b67bc34d4e3"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- python38Packages.pytest
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85386
