From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cegui: init at 0.8.4
Date: Sat, 23 Apr 2016 20:34:32 +0000
Message-ID: <14939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14939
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

0.8.4 instead of 0.8.5 because of http://cegui.org.uk/forum/viewtopic.php?t=7111 and https://bitbucket.org/cegui/cegui/issues/1120/bug-regarding-auto-window-children-element

Right now, the dependencies are fixed at specifically what is needed for opendungeons (will submit later). Should probably add all the withFoo flags for options, but we need to know what to set as default. [Here's the CMakeLists.txt](https://bitbucket.org/cegui/cegui/src/c89f9d44a5a5e65046c72626b7fab473b37db7d8/CMakeLists.txt) to get an idea of all the dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14939
base-commit: e169622bcc007421d9ecf5eea990b1d2b90bf110
