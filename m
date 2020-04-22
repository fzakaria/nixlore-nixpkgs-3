From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] memtest86plus: 5.0.1-coreboot-002 -> 5.31b
Date: Wed, 22 Apr 2020 16:29:49 +0000
Message-ID: <85790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85790
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### CAUTION, beta release
[`This build is not ready for production yet, because it lacks some feedbacks from beta-testers.`](https://www.memtest.org/#change)
despite this, i'd still like to see this merged as i have not found anyone for whom the current package works on bare metal

###### Motivation for this change
coreboot's v002 is broken for me, a significantly newer version than their master branch is available.

###### Things done

switched source from coreboot to memtest.org
(partially?) fixed checkPhase
set the description to the project's own
added myself as a maintainer as there currently isn't one set

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

###### Notes
- I'd love to see a nixos test for this :D

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85790
base-commit: 83fd591dec09681e74fff454292883eb99e0a765
