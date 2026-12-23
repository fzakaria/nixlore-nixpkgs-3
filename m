From: "raumfisch" <raumfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages.llvm: don't leak NIX_BUILD_CORES into LLVMConfig.cmake
Date: Wed, 23 Dec 2026 18:06:17 +0000
Message-ID: <606567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606567
X-GitHub-Login: raumfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also resolves the issue #456247

Currently, `llvm.dev` contains the core count of the build machine: 

- The `LLVM_LIT_ARGS` variable is configured as `--verbose -j${NIX_BUILD_CORES}`
-  LLVM writes that value into the installed `LLVMConfig.cmake` 

The change in this PR sets `LLVM_LIT_ARGS` to `--verbose` only, and limits lit through `LIT_OPTS` in `preCheck` instead, so `check-all` still runs with `NIX_BUILD_CORES` workers.

## Steps to reproduce

```console
$ nix-build -A llvmPackages.llvm.all --no-out-link --cores 16
$ nix-build -A llvmPackages.llvm.all --no-out-link --check --cores 12
```

On the base commit (67c76f587f49) the second command fails:

```
error: derivation '/nix/store/4l8rwgs2f1v5l1x0fr82q881bprsxkw3-llvm-21.1.8.drv' may not be deterministic: output "/nix/store/4kgrhhkp21q55wmnklrl58459cvgn4bj-llvm-21.1.8-dev" differs
```

With this PR it succeeds.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606567
base-commit: 0921f57f3bc040d8a1b6053b1714cfcebae526af
