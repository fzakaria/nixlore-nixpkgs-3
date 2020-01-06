From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install Python dependencies with Poetry
Date: Mon, 06 Jan 2020 18:59:57 +0000
Message-ID: <77119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77119
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am not able to install a Python project's dependencies with poetry using the latest `nixpkgs-unstable`. From the error, it seems that an inconsistent version of `pip` is picked up by poetry.

**To Reproduce**
Steps to reproduce the behavior:
1. `shell.nix`
```
with import (builtins.fetchGit {
  name = "nixpkgs-unstable-2020-01-06";
  url = "https://github.com/NixOS/nixpkgs-channels";
  ref = "nixpkgs-unstable";
  # `git ls-remote https://github.com/nixos/nixpkgs-channels nixpkgs-unstable`
  rev = "7e8454fb856573967a70f61116e15f879f2e3f6a";
}) {};

stdenv.mkDerivation {
  name = "example";
  nativeBuildInputs = [
    poetry
    python3
  ];
}
```
2. `pyproject.toml`
```
[tool.poetry]
name = "example"
version = "0.1.0"
description = ""
authors = ["Roberto Di Remigio"]

[tool.poetry.dependencies]
python = "^3.6"

[tool.poetry.dev-dependencies]
pytest = "^5.3.2"

[build-system]
requires = ["poetry>=0.12"]
build-backend = "poetry.masonry.api"
```
3. `nix-shell` and then `poetry install`
The virutal environment and the lock file are created (correctly, I guess) but then everything fails with:
```
Creating virtualenv example-W-WIpF-D-py3.7 in /home/roberto/.cache/pypoetry/virtualenvs
Updating dependencies
Resolving dependencies... (1.4s)

Writing lock file


Package operations: 5 installs, 6 updates, 0 removals

  - Updating more-itertools (5.0.0 /nix/store/3i0ppxc9liwmm7adsdyvisnf7w79947k-python3.7-more-itertools-5.0.0/lib/python3.7/site-packages -> 8.0.2)

[EnvCommandError]
Command ['/home/roberto/.cache/pypoetry/virtualenvs/example-W-WIpF-D-py3.7/bin/pip', 'install', '--no-deps', '-U', 'more-itertools==8.0.2'] errored with the following return code 1, and output: 
Traceback (most recent call last):
  File "/home/roberto/.cache/pypoetry/virtualenvs/example-W-WIpF-D-py3.7/bin/pip", line 10, in <module>
    sys.exit(main())
TypeError: 'module' object is not callable
```
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/qghrkvk86f9llfkcr1bxsypqbw1a4qmw-stdenv-linux
copying path '/nix/store/qghrkvk86f9llfkcr1bxsypqbw1a4qmw-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.92, NixOS, 19.09.1774.a3070689aef (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(roberto): `""`
 - channels(root): `"nixos-19.09.1774.a3070689aef, home-manager, nixos-unstable-20.03pre205780.d942688fc13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77119
