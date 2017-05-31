From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 20:23:46 +0000
Message-ID: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently we have several places in NixOS which use global architecture-dependent modules:

* OpenGL drivers;
* Input methods;
* sane drivers;
* GTK engines;

All of those share common properties:

* They are necessarily "impure";
* They are architecture-dependent -- that is, 32-bit program must use 32-bit modules;
* They are commonly found through hardcoded paths or environment variables.

This patch allows NixOS modules to specify functions that return needed packages given a package set as value for `libraries.packages`. Those functions are combined and used to build per-arch environments in /run/current-system/${system}-lib where `system` is `stdenv.system` for a given arch. Also we add a way to specify PATH-like variables that refer to those directories in `libraries.environment`.

For now those paths are added in `LD_LIBRARY_PATH` like OpenGL drivers currently. We want to move from this when `libglvnd` allows us but meanwhile I sanitize all packages in `libraries.packages`, removing all non-directories in `/lib`. This shields people from accidentially polluting their library path by e.g. adding a VDPAU driver. To avoid sanitization one needs to use `libraries.unsafePackages`, the only current user now is our OpenGL module. When `LD_LIBRARY_PATH=/lib` is dropped this won't be necessary.

The end goal of this patch is to both streamline arch-dependent modules and add multi-arch support to things that don't have it now, for example IM modules. If implemented correctly all applications, both 32-bit and 64-bit, should have same themes, input modules, drivers and all other arch-dependent modules available in the system as long as `libraries.support32Bit` is flipped. Also we get rid of `/run/opengl-driver{,-32}` which I dislike personally (why have it when we already have `/run/current-system`?) :D

This patchset also cleans up our environment variables situation, some things being prerequisites to the main idea and some (DEs envvar cleanup) because they came along and were straightforward.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Initial implementation is finished and I'm now trying to build my system with this. Before continuing though I'd like to hear feedback from others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26287
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
