From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Wed, 11 Jul 2018 21:23:16 +0000
Message-ID: <43388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These are two more or less independent improvements to the neovim wrapper.
1st commit:
```
nix-shell -p pythonPackages.numpy
nvim
:!python -c "import numpy"
```
this will fail to see numpy.
This is because the neovim wrapper unsets PYTHONPATH.

With this fix, I checked that `:checkhealth` is fine with and without extraPythonPackages and within and out of a nix-shell modifying the PYTHONPATH.

2nd commit:
During testing the above fix, I built my system config with an overlay using the neovim from my nixpkgs checkout. I override this wrapper with a few `extraPythonPackages`. But these packages **disappeared completely**. They were not even a dependency of neovim. Indeed, *a python module from stable will be **silently ignored** by unstable `python.buildEnv`*.

https://github.com/NixOS/nixpkgs/blob/f601ecfb215195c2491ce49d8f8a637960ca494e/pkgs/top-level/python-packages.nix#L89-L98
https://github.com/NixOS/nixpkgs/blob/f601ecfb215195c2491ce49d8f8a637960ca494e/pkgs/development/interpreters/python/wrapper.nix#L12

python.withPackages is just as powerful as python.buildEnv but not so treacherous, and I lost enough time with this, so I switched to python.withPackages.

This changes the type of `extraPython{,3}Packages` but in a backward compatible way.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43388
base-commit: 6d2ab189159e9438be83da4ee251e4e620f6730e
