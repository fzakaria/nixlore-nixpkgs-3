From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: add options --closure, --dont-copy-channel and --dont-set-root-password
Date: Sun, 24 Jul 2016 15:29:43 +0000
Message-ID: <17236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17236
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It's sometimes annoying to have to set up configuration inside the chroot when the closure can be fully prepared outside the chroot and then copied in.

This can also be used to "upgrade" bootable USB-keys (without actually booting on them) which is where `--dont-set-root-password` also comes in handy.

Finally I generally don't use channels so I've also added `--dont-copy-channel`.
###### Things done

Tested with `nix-build '<nixos/release.nix>' -A tests.installer.simple` (but needs this patch: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-234782651 for I think unrelated reasons)
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17236
base-commit: 0050338610dc52adeed2318a1af5f67daabc1309
