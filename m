From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Agda rework
Date: Sun, 29 Dec 2019 18:29:44 +0000
Message-ID: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Current Agda infrastructure is 5 years old
- There are a lot of broken agda packages
- There is a lot of confusion on how to use the agda infrastructure (see: #62546 , https://www.reddit.com/r/agda/comments/efjr39/agda_on_nixos/ )
- Agda has it's own library framework now
- Some agda packages have weird names

Fixes #60271
Fixes #62546

###### Things done
- Removed broken packages which have no hope of being fixed
- Remade the agda builder to use the new library infrastructure of Agda
- Made the current working agda packages work with this infrastructure
- Fixed agda-prelude so that it actually builds everything
- Renamed packages into an `agda` scope
- Added package `agda-categories` (this can be split into a separate PR but I wanted to check that agda packages with agda dependencies worked)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @jwiegley @laMudri

There should possibly be some documentation for this

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76653
base-commit: 9732342fe8c4a720f22c86e8dc2638a16be0c04f
