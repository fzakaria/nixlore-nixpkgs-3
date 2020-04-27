From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] palemoon: 28.8.4 -> 28.9.1, add GTK3 option
Date: Mon, 27 Apr 2020 23:51:39 +0000
Message-ID: <86157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86157
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New releases came out. Was hoping the update bot would pick up on them like before but it didn't, prolly due to the project moving to a different location.

Should be backported to `release-20.03`, due to the usual security updates.

###### Things done
Src changed to the new location of the project. Configuration updated based on the current build settings requirements. A GTK3 option has been added as it's now officially sanctioned to be used with the official branding. GTK2 still seems to be the default, but I briefly tested a x86_64 GTK3 build and it seemed to work fine. i686 builds is entirely untested on my end.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
531405504 (28.8.1, haven't updated in awhile) -> 474916144
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86157
base-commit: 697bff74fd9bad0eb19404756532838bd0204f3c
