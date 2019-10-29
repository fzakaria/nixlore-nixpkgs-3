From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.isort: Add explicit setuptools dep and bin test
Date: Tue, 29 Oct 2019 00:20:11 +0000
Message-ID: <72204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72204
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
isort's executable script has a dependency on `setuptools` (although this dependency doesn't appear to be expressed in the pyproject for it), which was not previously present. This issue wasn't originally exposed, but f7e28bf5d818192 resulted in it surfacing somehow (I assume by effectively removing `setuptools` from implicitly being in `propagatedBuildInputs` in some respect...?).

This makes the dependency explicit, and also adds a minimal test of the executable script to catch future issues of this nature.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] ~~Ensured that relevant documentation is up to date~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @FRidh I suspect there's a few other packages around that will turn out to have implicit dependencies on `setuptools`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72204
base-commit: 064ccfd19b68e17f8d04498d4bce6959b9554660
