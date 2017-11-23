From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Thu, 23 Nov 2017 10:37:36 +0000
Message-ID: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When `build-cores` is less than the number of CPUs, `make -l$NIX_BUILD_CORES` keeps the remaining CPUs unutilized, even when `max-jobs` is greater than 1. This is good if you want to dedicate those CPUs to something other than Nix builds, and it is bad if you want to balance `build-cores` with `max-jobs` to maximize utilization of the system without overloading it. To achieve the latter goal `make -l` should be given the optimal load average which is now available in `$NIX_MAX_CORES`.

The implementation mirrors Ninja:
https://github.com/ninja-build/ninja/blob/e234a7bd/src/ninja.cc#L222-L233
https://github.com/ninja-build/ninja/blob/e234a7bd/src/util.cc#L473-L481
(`getconf _NPROCESSORS_ONLN` works on Linux and Darwin.)

If keeping some CPUs unused is desirable, Nix may add an option and export `NIX_MAX_CORES` with its value for the builder.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31965
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
