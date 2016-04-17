From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] freeorion: init at 0.4.5
Date: Sun, 17 Apr 2016 11:53:09 +0000
Message-ID: <14775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14775
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Using the released 0.4.5 results in a problem (presumably https://github.com/freeorion/freeorion/pull/426 ) that results in a unplayable slow game.

The build script for requires the .git and git itself (it works without it on the released sources archives).

thanks @nico202  and @manveru  for the help!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14775
base-commit: 3841029b81710846d8a46824b9bb481410f4a7d2
