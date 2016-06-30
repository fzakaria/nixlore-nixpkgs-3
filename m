From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Gtk : Enable wayland support on Linux
Date: Thu, 30 Jun 2016 08:52:48 +0000
Message-ID: <16617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16617
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gtk3 is currently compiled without wayland support.
This pr enables it by default on Linux, (as it is already done in most other distributions).

I haven't tested it much, except on the packages I use, because I don't have the build power to rebuild the whole dependency closure of gtk3 (but I hope this won't bring much trouble, as the wayland backend is only supposed to be active if the `GDK_BACKEND` env var is set to `wayland`).

Note: This triggers quite a huge rebuild, should I submit the pull request to staging instead ?
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16617
base-commit: 0630771674745cb8c943a0f87ae7bfc2f2d629f1
