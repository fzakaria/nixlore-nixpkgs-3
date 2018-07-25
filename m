From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 00:51:21 +0000
Message-ID: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to start from this, and work towards packaging all the libraries this way. Then we can:

1. Go from 2 cross compilers ("stage static" "stage final") to just 1
7. Easier LLVM cross compilation without needing to work around the 2 GCC dance.
2. Radically simplify CC wrapper (compiler-rt is already built separately)
3. Simplify native and cross boostrapping (as libraries and tools can always be built separately during bootstrapping)
4. Help with @angerman's windows improvements (where custom bootstrapping is needed as some more GCC libraries require `libc`).
5. Radically simplify GCC derivation. There might be net more code, as at least `libgcc` is hard to build on its own, but the each derivation will be much simpler
6. Build `libstdc++` separately for `libstdcxxClang`

This is analogous to @kirelagin and @matthewbauer's work rebuilding GHC wired-in libraries.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] cross ->linux
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44069
base-commit: 52e7494186d336c4d413c6a7081a387740a02b3d
