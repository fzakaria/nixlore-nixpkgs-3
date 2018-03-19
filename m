From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 11:08:02 +0000
Message-ID: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* ~~Removes somewhat need for LD_LIBRARY_PATH in NixOS (it's still left for other usecases but it would be much more simple to get rid of it now)~~ (actually not because GLX vendor implementations are searched by name -- it would be needed to patch those too. Still, at least no libraries should be overridden now with `LD_LIBRARY_PATH` in usual case, it should be only used for `dlopen` search);
* Shrinks closure size of both `libGL` and `mesa_noglu.out`;
* ~~Fixes https://github.com/NixOS/nixpkgs/issues/9415 with newer video drivers.~~ (actually not because `libc`/`libstdc++` would still mix -- it needs something akin to `libcapsule`. Would help with simple cases though)

Besides doing the move itself I've done two more changes:

* Dropped X libraries from our `display-manager.service`'s `LD_LIBRARY_PATH`; see commit message for why was it done. tl;dr: it seems to not be needed anymore so this is a cleanup.
* Added `virgl` driver to Mesa and OpenGL support to Qemu. This still doesn't work (Qemu segfaults when using OpenGL support and trying to get virgl acceleration) but hopefully we won't need another mass rebuild to fix this. Initially I wanted to use it for testing this change.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested on:

1. A system with unfree NVIDIA drivers (my desktop, full configuration);
2. A system with Mesa drivers (my laptop, full configuration);
3. Steam;
4. Bumblebee.

This can break packages; usual fix is to add `mesa_noglu` (for `gbm`, `dri` and other dependencies) or `libdrm` (it was propagated before I think).

cc @vcunat (I remember you tried this some time ago).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37369
base-commit: a59cbaee39dae2fb500db58b76bb109e4f013307
