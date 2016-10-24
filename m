From: "AbigailBuccaneer" <AbigailBuccaneer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gmad: init at HEAD
Date: Mon, 24 Oct 2016 17:10:13 +0000
Message-ID: <19831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19831
X-GitHub-Login: AbigailBuccaneer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[gmad](https://github.com/garrynewman/gmad) is a utility that packages addons for the game Garry's Mod to be published to the Steam Workshop. It's available inside binary distributions of Garry's Mod, but it's not suitable to install Garry's Mod (which costs money and takes multiple gigabytes of space on disk) on a small build server. My intent is to use gmad and Nix to automate creating and publishing Garry's Mod addons.

This pull request also adds [bootil](https://github.com/garrynewman/bootil), a utility library that's a requirement of gmad.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19831
base-commit: ef45c1928aecee3ef92394d696435cd6af2faca0
