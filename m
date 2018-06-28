From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 28 Jun 2018 09:09:10 +0000
Message-ID: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Enable the build on Darwin.
Speed up testing

###### Things done

I use this update to remove ``elfutils`` from the ``nativeBuildInputs`` because it was only needed for Model Checking. This should enables the build on Darwin without this option which is activated by default.

Also I add a falg to Ctest command to enable parallel run of the tests

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42721
base-commit: ba15c00e9869f2734ad9c8456f4ed778e69acf54
