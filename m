From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hplip: use mkPythonDerivation
Date: Wed, 26 Oct 2016 08:37:02 +0000
Message-ID: <19882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19882
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix https://github.com/NixOS/nixpkgs/issues/19469 and https://github.com/NixOS/nixpkgs/issues/19878.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Use `mkPythonDerivation` since `hplip` is a Python package that doesn't use `setuptools`. Note that a
`setup.py` is provided, however, using `buildPythonPackage` fails.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19882
base-commit: 85a87f5155f66dbdfcdb9869f4bd4f2a10fe8e2c
