From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webkitgtk: remove 2.10.x, add 2.14.x
Date: Thu, 22 Sep 2016 20:34:05 +0000
Message-ID: <18850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18850
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

2.14 is needed for gnome 3.22
2.10 looks unused to me

What's the best way to check if we can switch from 2.12 to 2.14? Should I file another PR against staging with that change to get failure reports from hydra in a day or so? It's too much to compile for me.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

We already have 3 versions of webkitgtk in nixpkgs. Maybe it is time to remove

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18850
base-commit: 38f9d995ab77ce01739c7f76eced81b1ce659573
