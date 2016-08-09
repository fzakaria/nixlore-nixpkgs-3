From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add wscat, a tool for accessing web sockets
Date: Tue, 09 Aug 2016 18:01:56 +0000
Message-ID: <17618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17618
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

wscat is a tool for accessing web sockets, in the spirit of socat, netcat, etc.
Very useful for testing your web sockets.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note that I could not use the npm2nix tool to generate the actual file, because as I understand, that generation functionality is currently broken. I did run it for wscat individually and I have insertion-sorted the dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17618
base-commit: 4c43ac2db55a4313313d6d6393c40b771ae4c0ad
