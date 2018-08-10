From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nodePackages.jake init, nodePackages.madoko init
Date: Fri, 10 Aug 2018 19:11:16 +0000
Message-ID: <44879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44879
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding two packages to nodePackages.

Jake is a javascript build tool, based on/named after rake, make, etc.
Madoko is a simple markdown -> html processor.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~ No relevant tests
- [ ] ~Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~ No dependents
- [X] Tested execution of all binary files (usually in `./result/bin/`)
Successfully built with jake / produced page with madoko
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
Too difficult to compare all of nodePackages (several broken packages, conflicts when combining). Sizes of just these packages, assuming no new dependencies are 1.1M for jake, 4.9M for madoko
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44879
base-commit: 68b5f51d6fc4bb0474bef55e75c3ec61deaf4517
