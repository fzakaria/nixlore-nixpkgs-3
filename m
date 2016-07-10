From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lighthouse: init at 2016-01-26
Date: Sun, 10 Jul 2016 21:58:30 +0000
Message-ID: <16849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16849
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A nice dmenu alternative: https://github.com/emgram769/lighthouse

  http://i.imgur.com/Z6W0Ube.gif

Note some unusual modification were required:
1. Stripped the Makefile from some pkg-config tests that didn't work right.
2. Written a special script called _lighthouse-install_ placed next to _lighthouse_ in _$out/bin_ that deploys the _~/.config/lighthouse_ configuration files. Those normally getget deployed with _make config_.

Overall, the user simply evokes _lighthouse-install_ in the shell before the first run.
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16849
base-commit: ec5ec3141105b6ca26bc32342c2273fc12b0fd52
