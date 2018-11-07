From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Wed, 07 Nov 2018 10:12:38 +0000
Message-ID: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This upgrades ceph to the latest version. Closes #42830.

There are caveats:
  * The dashboard is not included. This seems to be in line with other distributions, upstream master has a less byzantine build system for it coming.
  * The package builds its own boost, I couldn't get it to locate ours.
  * I ended up making changes to generic.nix that probably would break ceph 12, and I didn't see a reason to maintain several simultaneous versions, so I merged it with default.nix (in it's own commit).

Additionally I added a `client` output containing just enough to manage `rbd` mounts (modelled on debian's `ceph-common`) and fixed some permission and path stuff in the module (see commit).

Ping @nh2, @wkennington, @adev, @ak3n.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49866
base-commit: 5781856630d734738aae55f5bc15e71b210aeb10
