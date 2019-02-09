From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/bamf: generate bamf-2.index
Date: Sat, 09 Feb 2019 03:00:24 +0000
Message-ID: <55470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55470
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bamf wants this index of certain desktop file keys
so it can match application windows to desktop files.

I'm guessing it's obviously faster than enumerating all
the directories for them.

See:  https://git.launchpad.net/bamf/tree/src/bamf-matcher.c

###### Motivation for this change
Recalled that I probably should be doing this.
~However I think that the index won't have any data
from programs installed with `nix-env`.~

~Not sure what I'd need to do to fix this (activation script?).~

###### Things done

- [x] Built Pantheon in a vm and checked that the system result had the index

###### I probably need to check if bamfdaemon is actually using the index and this isn't naive.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55470
base-commit: 86c39d353383c6561479a6970bc605f10578f3e1
