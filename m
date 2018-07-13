From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 09:49:26 +0000
Message-ID: <43470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dwarf Fortress unfuck, dfhack, and TWBT are tied to specific Dwarf Fortress versions, which makes the package harder to maintain and useless for people who want to run an older (or newer) version of the lazy pack. Let the user decide the Dwarf Fortress version, and we'll choose the versions of unfuck, dfhack, and TWBT for them based on the latest available for those versions.

Also, improve the launch behavior of Dwarf Therapist by creating a symlink to `memory_layouts` in the user's home directory, similar to how Dwarf Fortress already behaves.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43470
base-commit: 9082a008d147c69538fedb045aacf34942ea1700
