From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] poppler_0_61: add patch for CVE-2019-9959
Date: Sat, 12 Oct 2019 16:52:54 +0000
Message-ID: <71042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71042
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
We still have an older 0.61 release of poppler in the tree (`poppler_0_61`). This should fix CVE-2019-9959 for it.

https://nvd.nist.gov/vuln/detail/CVE-2019-9959

Added a custom patch because while the upstream fix _does_ apply as a patch, it doesn't take into account the openjpeg1/openjpeg2 split 0.61 still has (simply requiring a duplicated section).

While I was here I also bumped it from `0.61.0` -> `0.61.1`.

For the main `poppler` package, we should be looking at merging #60701.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71042
base-commit: e9aa14c0252d1d7f970e52c30e1970a9c5dd3d40
