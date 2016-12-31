From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emscriptenfastcomp: build using cmake and use cc-wrapper
Date: Sat, 31 Dec 2016 18:44:20 +0000
Message-ID: <21554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21554
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current emscripten package does not support building without `EMCONFIGURE_JS=2`: emscripten then builds conftest executables using the native x86 compiler, and that fails with `crtend.o not found`.
This PR fixes the issue, at least if you use `pkgsi686Linux.emscripten`.

cc maintainers @qknight @matthewbauer: I have tried to test the `emscriptenPackages` derivation, but `libxml2` fails even on master.

The reason it only works on 32-bit is that neither clang nor emscriptenfastcomp support `-m32`:
```
> $(nix-build -A clang)/bin/clang -m32 test.c
In file included from test.c:1:
In file included from /nix/store/1igqwf6zhpc3p8vlfb10pw400xy0d1xy-glibc-2.24-dev/include/stdio.h:27:
In file included from /nix/store/1igqwf6zhpc3p8vlfb10pw400xy0d1xy-glibc-2.24-dev/include/features.h:392:
/nix/store/1igqwf6zhpc3p8vlfb10pw400xy0d1xy-glibc-2.24-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file
      not found
# include <gnu/stubs-32.h>
          ^
1 error generated.
```
@shlevy @vcunat @copumpkin Is there an easy way to have a multilib-capable clang?  I tried `wrapCCMulti (wrapCC ...)`, but that builds clang twice and then still fails with `-m32`.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21554
base-commit: 1fa75a5bb7cdb9f2413d8b20726ce69523bfe4c6
