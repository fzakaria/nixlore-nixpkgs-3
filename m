From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Wed, 27 Jun 2018 22:24:08 +0000
Message-ID: <42679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[VCV Rack](https://vcvrack.com/) is an interesting and relatively new [Eurorack](https://en.wikipedia.org/wiki/Eurorack) emulator.

There are a few problems I have with packing it, so your help would be appreciated.

Currently the following points need to be addressed:

- [x] Get installation working (there is no `make install` target, but it builds in a nix-shell)
- [x] Check whether all derivation dependencies are really needed
- [x] Better names for the overridden dependencies, i.e. with commit date
- [x] Check if we have permission to use the VCV name. **Edit:** I asked via mail and got an OK. Any ideas how to document that permanently?

It would be nice to fix these points:

- [x] Fetch all dependencies via Nix facilities, i.e. don't use `fetchSubmodules`. This would also allow to specify a tag instead of a revision for `fetchFromGitHub`
- [x] Cleanup/sort derivation arguments
- [x] Check if we can update the overridden dependencies in general
- [x] Maybe override optimization, as `-march=nocona`  doesn't match the Nix default
- [x] Address `glfw` error when building against `master` on `nixos-18.03 systems` (See https://github.com/NixOS/nixpkgs/pull/42679#issuecomment-400852126)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42679
base-commit: 877899fdb911f6dad2a7ca11a62792b31d20146f
