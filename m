From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:04:46 +0000
Message-ID: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130446.VYtT7i4d0fDcy3BBM6yd_rPsw0rOTK0TrssJUdb5T2I@z>

Follows on from https://github.com/NixOS/nixpkgs/pull/578136 now that a diff is possible.

## Change Guide

Init `rocmPackages` at 10.0. This clears out large amounts of diffs introduced as part of the work upstream to migrate to `therock` build infrastructure upstream. I've chosen not to include to include changes to downstream packages like `ollama`/`torch`/`vllm` as they generally require separate focus and attention to each package.

Good chunk of changes involve updating testing definitions to function post update. A short cut to invoke them is included in `rocm-tests`.

Commits are roughly in dependency order. Here are the more complex commits:
- `llvm` mostly needed patch changes. One footgun mitigated in overriding a `libClang` reference.  e3b1035d6d91d5a32ed4866779a6c4284349823b
- `clr`/`roctracer` form a dependency loop so they're in the same commit 1a3d91db1c43b95cdb4e54ab5de827c38443fe8d
  - impure test `spirv` does not function with this change set. A possible solution could come from packaging [SPIRV-LLVM-Translator](https://github.com/ROCm/SPIRV-LLVM-Translator) but needs some more investigation
  - impure test `opencl-cts` uses `overriderAttrs` to update `opencl-cts` as it's in tree.
  - compatibility matrix updates to follow [upstream](https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950)
- `rocm-bandwidth-test` dropped from the package set 160388638170bc62021c8193fada0b5a6428973a
  - replacement projects will be initialized in separate PR
- `rccl` removed the `mscclpp` dependency and dropped it from package set.  de649ed8afb6b6808c898708ad11a590d02b77d6
  - `mscclpp` version has drifted out of date and the build had the dependency disabled
  - https://github.com/ROCm/rocm-systems/pull/4340 removed the code upstream
- `rocprofiler-sdk` more patch work 99735d4672604983370f9ec1336af847e2337888
  - minimal patch to remove start up deadlock pulled out of https://github.com/ROCm/rocm-systems/pull/7789. PR will apply cleanly to 10.2 and be included in 10.3
- `libdivide` init at 5.4.0 as a dependency of `hipblaslt` 27bb75db6cc07e9a641c4586464f9b0d71a74c64
- `composable_kernel` has a few significant changes. d053907bfa377c56f1c3e0cf8fd3e66431875b3e
  - https://github.com/ROCm/rocm-libraries/pull/5945 split several make targets into multiple pieces requiring renaming
  - added `dlKernels` targets
  - attempted to include more targets for `!miOpenReqLibsOnly` libs
  - split the groups that run for an hour or more into smaller pieces
  - exposed the tensorOpBuilder to better enable overlaying the package
  - test flags updated and validated, they appear to be picky about exact combination
  - tests build a large set of targets and take hours to run. The difference in flags means reusing parts builds appears untennable
- `hipblaslt` includes `rocroller` and more aggressive memory patching to stay under 64 GB 3e1657d6fcd5fa62e02db3bd3ebb9181ac13a9d4
  - cap parallelism: https://github.com/ROCm/rocm-libraries/issues/1242
  - more aggressive memory saving: https://github.com/ROCm/rocm-libraries/pull/2073
- `hipfile` init at 10.0 as it will be required by `torch` 8e401b82dcd92f172019c9e321e82ea0639800b2
- `rocwmma` includes an impure test with long build times 366f84357211211ddf0f9d8c38a91d708283d9e1
- `rocsolver` removed gpu target filtering 802773e402e31f32cec11c03ef261b737d22c2de
- `hipsparselt` supports `gfx1250` while outside the compatibility matrix for 10.0 5af3b3faedb6097845bd3478845fc8cff29c86d8
- `hipblas` tests/benchmarks required reworking `openblas` `lapack` wiring 063d5f780ab6d09de198c17f122a62b82ec8dfb5
- `miopen` uses `overrideAttrs` to pull the correct copy of `frugally-deep` needed for `impureTest` 4d95c22947209db99f71286300a7e3d220be23fc
- `migraphx` will require `rocmlir-triton` in the next release. `rocmlir-triton` left out of the set for 10.0 630b20dd10b4eeda7a6f148b8655761331699248
- `mivisionx` updated/init to `3.6.0` as the latest release. The package currently sits outside `therock` and doesn't currently have 10.x release tags 8a31cbe1dee0161c3d4d37b671e63df22f183a97
- `rocm-tests` adds a utility test that just builds all working/non-broken tests from the package set e2dc055798d36aaec41447c6a758c80af96e5d08
  - downstream dependencies (`torch`/`ollama`/`vllm`) intentionally not included

### LLVM
  - future changes are needed to reorganize the overlay. The base `llvm` package set generally uses the base name `libClang` rather than `clang` when passing references internally (in tests for example). That leads to confusing failures when making changes.
  - properly using `patchFn` will be needed in 10.1 as the patch set drifts again
  - restructuring out the overlay from the mechanics of building the package will help with self hosting the build. This can come after a 10.2 set of work

### Other
- I can tac on 10.1 and 10.2 changes as well if desired. Cleaning their working set of patches up will take more time and I would be adding them in a similar fashion to the current commits.
- `rocprofiler-sdk` changes continuously through the releases
- `hipblaslt` may need to be split in a similar way to `composable_kernel`
- `rocblas` could be split up in a similar although different way (it does not share the same `tensile` dependency)
- I can also move `opencl-cts` `frugally-deep` `amd-aiter` into the package set if desired. The first two exist only as dependencies of this package set and must bet updated in sync with it.
`amd-aiter` is in a halfway state atm, It and `aotriton` exists more as dependencies of torch than as `rocm` package entries. Both packages require updating to catch up to `torch`
- The `spirv` test update I'll defer without outside input as it requires more than mechanical changes.
- Can include release notes if desired. Differed atm pending feedback and 10.1/10.2 work.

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598757
base-commit: 276ffc24b2c9cfc457b030ea22adea3cb8fbc5f3
