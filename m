From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] set phpOptions per phpfpm pool, instead of applying to every phpfpm pool
Date: Sat, 02 Mar 2019 01:31:25 +0000
Message-ID: <56625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56625
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A follow up to https://github.com/NixOS/nixpkgs/pull/55742 which better sandboxes phpfpm pools, allowing for more reproducible systems.

- [ ] @peterhoeg I've never used zoneminder and there isn't a nixos test - can you test and/or do you approve?
- [ ] @dasJ I've never used icingaweb2 and there isn't a nixos test - can you test and/or do you approve?
- [ ] @ts468 I've never used restya-board and there isn't a nixos test - can you test and/or do you approve?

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
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56625
base-commit: 93ce3df6b51d19afded3b50d99d7e88912cbc810
