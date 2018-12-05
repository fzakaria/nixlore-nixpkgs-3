From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Wed, 05 Dec 2018 20:59:27 +0000
Message-ID: <51588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`autoPatchelfHook` correctly restricts the architecture of libraries patched into RPATH, but it does not check that the correct dynamic linker is used for INTERP; instead, it always applies the host's native dynamic linker. This can result in 32-bit binaries using `ld-linux-x86-64.so.2` on x86-64 systems, for example.

~~This change passes in both the native and 32-bit linkers for the host platform (note that these can be the same depending on the platform). `autoPatchelfFile` then applies the 32-bit linker for ELF32 files, and the native linker otherwise.~~

This change searches for interpreters in `$NIX_CC/nix-support` that support the architecture of the patched binary. When building in a multilib stdenv, only a matching interpreter will be patched, otherwise the build fails (with an appropriate error message).

Mixed 32- and 64-bit binaries can now be patched automatically by `autoPatchelfHook` with no manual fixup needed. I tested existing packages (which are not mixed) using `nox-review` on an x86-64 machine, and also by building `nixpkgs.pkgsi686Linux.<pkg>` for the smattering of packages using this hook that build on i686 natively.

cc @aszlig

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51588
base-commit: 3861b9c19e755fcf02ac66579bb3d8da44033660
