From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Mon, 03 Jun 2019 20:27:35 +0000
Message-ID: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. The Azure images are old and there are issues with them:
  * #62228
  * #39523 (this PR does not address, I think that security change should be in a separate PR)
  * #36262
2. The current scripts require a number of pre-requisite steps and are not easy for non-maintainers to pick up and just start using.

Please see the new `nixos/maintainers/scripts/azure/README.md` for an explanation of what I've added and how to use it.

These changes:
1. Make it very obvious where to find images, how they were built, how to reproduce them for ones self.
2. Make it easy to re-use a single function to build custom Azure images with custom nixpkgs.

Remaining TODOs are listed in the README. I'd also like to figure out the Nix API that would be appropriate for allowing callers of `mkAzureImage` to be able to pass-in the other stuff make-disk-image takes, or extra nixos modules, etc.

This is a WIP since I have some TODOs I'm finishing, but since I've started bugging people in IRC, I wanted to open this.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62635
base-commit: f7c1ca17121ddbac5eac2e41f235f95525a56f88
