From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tortoisehg: 3.7.1 -> 3.7.3, refactor
Date: Fri, 22 Apr 2016 11:02:47 +0000
Message-ID: <14892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14892
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This updates TortoiseHg to 3.7.3 and adds alternative fix for #13523 and #13507. If upstream fixes [bug with setup.py](https://bitbucket.org/tortoisehg/thg/issues/4483/problems-with-setuppy-on-posix-systems), we can then remove the custom install phase entirely.

Ping @dckc @FRidh @joachifm as potentially interested persons.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14892
base-commit: 42d5aa8c23dbb2e46b46789bc007774b58b55541
