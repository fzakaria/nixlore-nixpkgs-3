From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vala: 0.32.0 -> 0.32.1
Date: Sat, 20 Aug 2016 13:40:17 +0000
Message-ID: <17865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17865
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

maintenance https://wiki.gnome.org/Projects/Vala/Release

Note: The latest vala (0.32) should become the current version instead of the older 0.28 since there were a lot of GNOME\GTK binding updates and general fixes related to other packages that are already part of Nix. ~~However, I'll push that in a separate PR later since hydra is pretty full right now as it is.~~ I opened an issue instead: https://github.com/NixOS/nixpkgs/issues/17869 It's a trivial file & namespace rename operation but a lot of GNOME \ GTK packages will need to be recompiled so I can't just push a PR and hope for the best ;)
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17865
base-commit: ba0f9cfa490a867f675cca4515c998d242c255eb
