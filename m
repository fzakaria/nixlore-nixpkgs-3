From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH
Date: Thu, 11 Jul 2019 16:08:54 +0000
Message-ID: <64634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64634
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Split from https://github.com/NixOS/nixpkgs/pull/25985.

Add a `sitecustomize.py` file that listens to `NIX_PYTHONPATH` and unsets it afterwards. This gives the same feature as both `PYTHONHOME` and `PYTHONPATH`, however, without preventing the user from using those environment variables, and without leaking the variable.

This variable is now used in `python.buildEnv`, thereby solving issues with a leaking `PYTHONHOME` which could break nested Python programs/environments.

In the future we may choose to use this as well in `buildPythonPackage`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64634
base-commit: ea06efc416811ab4035a154df2e7c359b1a2c935
