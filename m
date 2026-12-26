From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sat, 26 Dec 2026 20:52:31 +0000
Message-ID: <607766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226205231.RWcmBfw-eDhJYbHyV84PY5fFe9mBTpDagqufqyZfMic@z>

Fixes this build error:
```
| Run Hsc2Hs (Stage0 InTreeLibs): libraries/ghci/GHCi/FFI.hsc => _build/stage0/libraries/ghci/build/GHCi/FFI.hs
Command line: _build/stageBoot/bin/riscv64-unknown-linux-gnu-hsc2hs --cc=gcc --ld=gcc -I/nix/store/mpir96dmk3m68dv4kyqc8jx5carv6rkm-gmp-with-cxx-riscv64-unknown-linux-gnu-6.3.0-dev/include --cflag=-I_build/stage0/>
===> Command failed with error code: 1
compiling _build/stage0/libraries/ghci/build/GHCi/FFI_hsc_make.c failed (exit code 1)
rsp file was: "_build/stage0/libraries/ghci/build/GHCi/hsc2hscall13504-0.rsp"
command was: gcc -c _build/stage0/libraries/ghci/build/GHCi/FFI_hsc_make.c -o _build/stage0/libraries/ghci/build/GHCi/FFI_hsc_make.o -I/nix/store/mpir96dmk3m68dv4kyqc8jx5carv6rkm-gmp-with-cxx-riscv64-unknown-linux>
error: In file included from /nix/store/7p8qdayg54kcai6wbc0qr0wi6dpmn5aq-libffi-riscv64-unknown-linux-gnu-3.8.3-dev/include/ffi.h:87,
                 from FFI.hsc:33:
/nix/store/7p8qdayg54kcai6wbc0qr0wi6dpmn5aq-libffi-riscv64-unknown-linux-gnu-3.8.3-dev/include/ffitarget.h:36:2: error: #error "libffi was configured for a RISC-V target but this does not appear to be a RISC-V com>
   36 | #error "libffi was configured for a RISC-V target but this does not appear to be a RISC-V compiler."
      |  ^~~~~

Command failed
Build failed.
```
See https://gitlab.haskell.org/ghc/ghc/-/issues/28053

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux (pkgsCross.riscv64.nix-output-monitor)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607766
base-commit: f4fbb4a69a1e9b31d5be9d4596d9d1f454f799e6
