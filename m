From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gazeboSimulator: fix builds
Date: Wed, 07 Sep 2016 12:34:29 +0000
Message-ID: <18394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18394
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

gazeboSimulator.gazebo{6,7}{,-headless} are currently broken.

These changes fix the produced cmake files of two dependencies. I **guess** this is fallout from `multiple-outputs` since we now pass absolute paths for `--prefix` and `--libprefix` and the cmakefiles combines them into `<prefix>/<libprefix>` which results in a path like `/nix/store/<drv>//nix/store/<drv>/lib`.

This is a different approach than was taken in #15259 where `CMAKE_INSTALL_LIBDIR` was simply set to `lib`.
Not sure which approach is better but this should at least fix the builds.
CC @therealpxc #17578 #14921 #18209
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18394
base-commit: abdc5961c3cdf9f5893ea1e91ba08ff5089f53a4
