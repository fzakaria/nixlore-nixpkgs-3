From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.torch: find CUDA for JIT compilation
Date: Fri, 20 Nov 2026 03:52:44 +0000
Message-ID: <590726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590726
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120035244.J9NROCzne__sboH5E1swcd9Gv262-QgiRMUFssfHbmI@z>

Five changes to `python3Packages.torch`'s source build, from a downstream build of NVIDIA's NGC PyTorch containers on Nixpkgs. Each commit message has the details and links to torch's v2.15.0 sources.

- **CUDA for JIT compilation without a toolkit prefix**: `torch.utils.cpp_extension` and Inductor's CUDA/CUTLASS backends assume one CUDA prefix. The patch defaults `CUDA_HOME` to the `cuda_nvcc` torch was built with, adds the other CUDA packages' include and library directories (`lib.makeSearchPathOutput`, `lib.makeLibraryPath`) when that default is in use (a user's `CUDA_HOME`/`CUDA_PATH` still wins), and points Inductor's `cutlass_dir` at a store path with the parts of torch's CUTLASS it reads. This adds those headers and the CUTLASS subset to torch's closure when `cudaSupport` is on. The substituted values are `passthru.cudaJitPaths`, read through `finalAttrs`, so a build carrying its own version of the patch (e.g. on another torch commit) can reuse them; `cutlassDir` follows an overridden `src`.
- **Inductor's "is not comparable" crash after loop merging** (https://github.com/pytorch/pytorch/issues/200379): fetchpatch of https://github.com/pytorch/pytorch/pull/202487 (open upstream); 2.15.0 is affected.
- **`USE_LLVM_BOLT` off explicitly**: since 2.15.0, aarch64 CUDA builds BOLT libtorch whenever an `llvm-bolt` >= 21 is on `PATH`. Nothing puts one there today, so outputs don't change, but it shouldn't depend on `PATH`.

The two options leave the default drvPath unchanged (evaluated with `cudaSupport = true` on x86_64-linux and aarch64-linux). With `nvplSupport`, the package evaluates on aarch64-linux and is marked broken on x86_64-linux. With `uccSupport`, it evaluates on both. The two patches apply to v2.15.0 (`patch --dry-run`; the JIT-paths patch was rebased for one hunk).

**Not built yet**, hence the draft: torch hasn't been built from this branch on either platform. The same changes (the JIT-paths patch before its rebase) are built and used downstream on a newer torch commit (`875d8155`, NGC 26.10), on x86_64-linux (RTX 4090) and aarch64-linux (GB10).

Overlaps: textual conflicts with https://github.com/NixOS/nixpkgs/pull/562708 (`env`, `buildInputs`, `propagatedCxxBuildInputs`) and https://github.com/NixOS/nixpkgs/pull/581462 (both add a patch after `clang19-template-warning.patch`); no semantic conflict.

Prepared with an AI assistant (Claude Code), as the commits' `Co-Authored-By` trailers say.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590726
base-commit: 6323e7ef1749e28662043132d16d0c6504d69801
