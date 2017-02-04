From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] freerdp: 20160909 -> 20170201 and rename freerdpStable to freerdp_legacy
Date: Sat, 04 Feb 2017 12:16:12 +0000
Message-ID: <22432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22432
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

*NOTE*: ```weston``` still requires the old freerdp version, so until weston 2.0 is released, we cannot merge this.

The former "stable" version of FreeRDP was actually not stable - it just happened to have a released version while being both buggy and insecure.

The "unstable" branch hasn't seen a release in years, but everybody should be using this instead and I have been using it as a daily driver for ages.

This new version works beautifully here.

If/when at some point upstream does a normal release, we can bring back stable/unstable if needed.

As I am quite dependent on FreeRDP working properly, I will be commit to keeping this updated.

The commit used for this release follows the Arch Linux release.




###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22432
base-commit: 8ba043a54033b8c57609c5b7408c3b25805aa0b6
