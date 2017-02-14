From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] tox clients and libraries updates
Date: Tue, 14 Feb 2017 07:05:58 +0000
Message-ID: <22775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22775
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As I'm sick and tired of skype, I needed qtox to work properly.

As a young project there's been quite a bit of churn and it turns out a number of changes have been made to the libraries.

We currently have 3 versions of libtoxcore:

1) libtoxcore-old - the old API of the old library
2) libtoxcore-new - the new API of the old library
3) libtoxcore - the new library that everybody either has moved to or is in the process of moving to

All the tox clients have now been updated and those that can use the proper libtoxcore do (spoiler, we only have one user each of -old and -new).

All this came about because I wanted the latest qtox... Oh well.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Cc: @grahamc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22775
base-commit: ed8a59f44a8919dc9ad3f281d7e71dae91f5c3e4
