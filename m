From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: Move packages from all-packages.nix to python-packages.nix
Date: Wed, 09 Dec 2015 08:47:23 +0000
Message-ID: <11567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11567
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most Python packages are defined or called from `python-packages.nix`, but not all. Some are called from `all-packages.nix` and this can cause [trouble](https://github.com/NixOS/nixpkgs/commit/6cf4e29c4f33d40c6560e25f38071c3c6a876cbb) when including such package in a Python environment with a different version of the Python interpreter.

The solution is to call all Python packages/modules via `python-packages.nix`. That also means any `callPackage ../path/to/package/default.nix` in `all-packages.nix` needs to be moved to `python-packages.nix`. Preferably, the Nix expressions would also be using `buildPythonPackage` and be moved into `python-packages.nix` but this is not always possible.

List of modules to look at:
- [x] `foursuite`. I moved it already.
- [x] `ecdsa`. Removed duplicate.
- [x] `numeric`. Old, unmaintained, superseeded 10 years ago by numpy. I think we can drop it. The game castle_combat depends on it but is broken as well.
- [ ] `pyatspi`. Only Python 3 available now, but this is not clear since it is in `all-packages.nix` and not in `python-packages.nix`. Could you move this, @jgeerds ?
- [x] `psyco`. Last release from 2007. i686 only, and not used in nixpkgs. Drop it.
- [x] `pycups` Moved and updated it.
- [x] `pyside` should use [pyside-setup](https://github.com/PySide/pyside-setup) repository to get pip compatible version of pyside and ofcourse move it to python-packages.nix (by @garbas)

I will open a PR soon with some of the changes.

cc @domenkozar @garbas 

See also https://github.com/NixOS/nixpkgs/issues/1819

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11567
