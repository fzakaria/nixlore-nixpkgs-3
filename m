From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libselinux: fix Python binding
Date: Thu, 18 Aug 2016 10:50:45 +0000
Message-ID: <17817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17817
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See issue #17808 "libselinux Python bindings cannot be imported".
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Upstream has this fix but it's not released yet.

Without it, the Python module can't be imported because of a module
path problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17817
base-commit: 6c7fb932334a30ab976b5f909562296b5f46eba8
