From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_*,clang_*: allow src overrides
Date: Fri, 12 Jul 2019 00:13:55 +0000
Message-ID: <64647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64647
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While implementing #64319 it was discovered that it is not possible to override `src` for `llvm` and `clang` because the string interpolation of `src` is used to define an `unpackPhase`. This PR changes it to using environment variable so that it can be easily changed with `overrideAttrs`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested compilation of all pkgs that depend on this change using `nix-review pr --build-args "--option build-use-sandbox false" 64647 -p clang_35 -p clang_38 -p clang_39 -p clang_4 -p clang_5 -p clang_6 -p clang_7 -p clang_8 -p llvm_35 -p llvm_38 -p llvm_39 -p llvm_4 -p llvm_5 -p llvm_6 -p llvm_7 -p llvm_8`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64647
base-commit: ea06efc416811ab4035a154df2e7c359b1a2c935
