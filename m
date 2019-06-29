From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] phpfpm: revert #63156
Date: Sat, 29 Jun 2019 20:19:03 +0000
Message-ID: <63931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#63156 introduced incompatible+breaking changes and is causing more issues than anticipated. The module is currently in a state which is hard to understand, has required at least one fix so far (#63867) due to #63156, has unused function arguments, and generally has caused some breakage.

#63156 is a good change to make, but I think more work needs to be done first. I have taken the first steps toward that by cleaning up the module code so it is more understandable/easier to follow, which will hopefully result in less problems next time running phpfpm without root is attempted.

Since the first 2 commits are reverts I suggest looking at this PR commit by commit.

cc @Izorkin as the author of the PR
cc @dasJ because I used #63842 in this PR

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63931
base-commit: 6160a4ad692aea28c31c58591a824a17230ffdae
