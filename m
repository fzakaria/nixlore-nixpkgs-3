From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 17:36:14 +0000
Message-ID: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a version of https://github.com/NixOS/nixpkgs/pull/43833 made more conservative to *only* affect cross builds (well, anything enabling `strictDeps`). I hope that makes it conservative enough to land in 18.09. Sorry I didn't make this earlier, pre-fork.

The idea is that if `strictDeps` isn't defined, `HOST_PATH` is defined exactly the same as `PATH`. This means that `patchShebangs`, `patchShebangs --build`, and `patchShebangs --host` are all defined the same as each other and as `patchShebangs` is today.

I still like @matthewbauer's version for `staging` and 19.03 and beyond. The breakage it creates points us to things worth fixing, just not as part of the 18.09 deadline!

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46108
base-commit: 69b6db0ec5d871af72645fd6ee15e9f791c92615
