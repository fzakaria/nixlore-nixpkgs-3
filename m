From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Factorio: 0.13.8 -> 0.13.13, mod support
Date: Wed, 03 Aug 2016 14:09:03 +0000
Message-ID: <17479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17479
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding mod support for Factorio is especially helpful for the headless server, where there is no native mod manager.

Until I work out a way to fetch the mods list using their API, transform it into derivations, and host the derivations as a channel usable by nixos-channel, this feature will only be useful to expert users. I think using channels is the most appropriate / idiomatic approach? Please advise if you can think of a better way.

 I'm omitting from this PR the small sample of mods that I translated into derivations by hand.

I didn't like adding the top-level function `factorio-mkModDirDrv` to `all-packages.nix`, but I couldn't see any better solution to sharing the function between nixpkgs and nixos. Is there a cleaner way?
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17479
base-commit: 6e1f80eb9ddf806e40f659e57db061eb2aac7aa8
