From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "audit: 2.4.4 -> 2.6.6"
Date: Sat, 27 Aug 2016 01:43:49 +0000
Message-ID: <18027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18027
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's an display-manager black screen prolong halt (well over 10 minutes) followed by a stuck login. The issue has been replicated in two vms on two different machines with the following settings: https://gist.github.com/RamKromberg/1145eafc7a92a7515bfb63fca0fadf87

The discussion can be found over at the IRC logs (preceding 2016-08-27 01:30 for a few hours; Users: RamiK clever abbradar)

Notes: Disabling the networking doesn't work. It simply expedites the boot to tty.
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

This reverts commit 29ec1c6b09bbde3b874e839ec89d79b11c6865a9.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18027
base-commit: 58db7f508f815ac7c1e12e3abd8f7d0fcf25a0cb
