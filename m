From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Sat, 12 Sep 2026 20:27:57 +0000
Message-ID: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260912202757.BhzzpvdkIgJ9X-8UE2C_W8s8Z5dEf7PvNIZRJ2oBAJk@z>

Replaces https://github.com/NixOS/nixpkgs/pull/524570 as WIP/tracking for LLVM bump.

Known broken
- [x] llvm20 (due to `-Werror=c2y-extensions`): https://github.com/NixOS/nixpkgs/pull/575179
- [x] openshadinglanguage (https://github.com/NixOS/nixpkgs/pull/576221)
- [x] pkgsCross.wasi32.libcxx https://github.com/NixOS/nixpkgs/pull/597728
- [x] swift https://github.com/NixOS/nixpkgs/pull/593194
- [x] cargo-c
- [x] harfbuzz https://github.com/NixOS/nixpkgs/pull/524641
- [x] llvm23 https://github.com/NixOS/nixpkgs/pull/552246
- [x] openmp https://github.com/NixOS/nixpkgs/pull/575569
- [x] pango https://github.com/NixOS/nixpkgs/pull/562056 https://github.com/NixOS/nixpkgs/pull/559510
- [x] python3Packages.uharfbuzz https://github.com/NixOS/nixpkgs/pull/562054
- [x] ruby
- [x] spirv-llvm-translator (https://github.com/NixOS/nixpkgs/pull/575953)

Transitively broken
- [x] blender (openshadinglanguage)
- [x] firefox (openmp, pango, pkgsCross.wasi32.libcxx)
- [x] mesa (spirv-llvm-translator)
- [x] nodejs (llvm20)

Been using this kick-the-tires on darwin
```
with (import ./. { });
{
  inherit
    hello
    ispc
    ghc
    nodejs
    boost
    firefox
    mesa
    blender
    ;
  inherit (python3Packages)
    numpy
    ;
  inherit (qt6Packages)
    qtwebengine
    ;
  inherit (rubyPackages)
    cocoapods
    ;
  inherit (rustPackages)
    cargo
    ;
}
```

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562683
base-commit: cd808d879224026945743fff6bad7f4d9432c32e
