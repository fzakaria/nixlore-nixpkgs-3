From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redis: Try to fix cross-compilation
Date: Thu, 29 Aug 2019 14:24:45 +0000
Message-ID: <67694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67694
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note**: This makes redis use libc malloc when cross-compiling to ARM. This may or may not degrade performance.

The reason for this is vendored jemalloc with Redis' patches. The makefile for deps has hardcoded configure flags for jemalloc, and as a result, it is unable to cross-compile it.

This may be ugly, and may be rejected. There is an alternative, which is fixing the vendored jemalloc build and sending patches upstream, but I'm proposing this as a temporary fix.

The build for this is available at https://glovebox.fireburn.ru/job/nixos-armv7l/nixos-unstable/redis-libc-malloc, built against latest nixos-unstable channel.

###### Motivation for this change
Redis won't cross-compile, particularly for ARM. I'm trying to fix it here.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
cc @globin @berdario

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67694
base-commit: 097ae482d42815d6698b9799218a7ecc3e998c64
