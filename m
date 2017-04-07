From: "techhazard" <techhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: add `system.copySystemConfiguration = true;`
Date: Fri, 07 Apr 2017 12:54:58 +0000
Message-ID: <24707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24707
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
nixos-generate-config: add `system.copySystemConfiguration = true;`

This adds the above line to `nixos-generate-config.pl` and explains its
effect.

This is added as an initial method for backing up `configuration.nix`
which is useful for both novice users (which do not split-up the file as
quickly) and for advanced users (before they have configured backups).

Added because of github PR #16922 and [noobs](http://lists.science.uu.nl/pipermail/nix-dev/2017-April/023379.html) (e.g. myself)

As argued in the PR (#16922) it makes little sense to have the default setting set to true, but the arguments of [@ryantrinkle](https://github.com/NixOS/nixpkgs/pull/16922#issuecomment-292218600) and [myself](https://github.com/NixOS/nixpkgs/pull/16922#issuecomment-292520132) still stand: It is very convenient to have backups in the initial setting up of a new nixos system.


I have not yet run any test with this, because I don't know how to build the new `nixos-generate-config`. Could someone help me with that?

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24707
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
