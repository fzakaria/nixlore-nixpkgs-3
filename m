From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nwjs: use correct nwEnv and rpath
Date: Sun, 01 May 2016 12:46:30 +0000
Message-ID: <15133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15133
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is related to changes in fontconfig, pango, dbus and udev. They needed `fontconfig.lib` instead of `fontconfig` for instance. This also adds the correct libstdc++ path to rpath. Previously libstdc++ was in `stdenv.cc`, but apparently not anymore.

This should fix issues with popcorntime.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15133
base-commit: 594bdfc74d0ac304d704eda9965fa66c6b06c1b9
