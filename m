From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Sun, 04 Oct 2026 15:02:09 +0000
Message-ID: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150209.FaFR-98mDoZRQUIuXhfekWi8s3o3wiZ8T4CjXeJxKgk@z>

## Review stack

This is one of three PRs that go together. Each one is based on `master`, so
every diff in nixpkgs repeats the commits that sit below it:

1. [#566223](https://github.com/NixOS/nixpkgs/pull/566223): fetch the open kernel module sources from NVIDIA, and move `nvidia-modprobe` into `nvidiaPackages`
2. [#519313](https://github.com/NixOS/nixpkgs/pull/519313): move the driver derivation into binaries.nix, and find `nvidia-settings` data via XDG
3. [#570177](https://github.com/NixOS/nixpkgs/pull/570177): build each driver in a scope, and expose the userspace tools without a kernel

This PR is 3 of 3.

This step has the branch-layout breaking changes: `hardware.nvidia.package` is a branch, the driver outputs move to `.driver`, and the old output names warn. Step 1 already changed the custom-driver arguments.

## Motivation

#498612 left one thing open. SomeoneSerge called `passthru .open` "a mistake, a bad ux, and a source of confusion" and proposed a subscope with `package = kernelPackages.nvidiaPackages.535.open`, and Kiskae agreed and asked for the flat `nvidia_x11_*` names to be retired. That is what this does: `nvidiaPackages` is the scope, each branch is an extensible set, its kernel modules are members of it, and the flat names sit behind `config.allowAliases`.

The other reason is `pkgsLLVM`. `nvidiaPackages` is constructed inside the `packagesFor` scope in `pkgs/top-level/linux-kernels.nix`, where `stdenv` is the kernel's, and `pkgs/top-level/variants.nix` only marks `pkgsLLVM` without pointing anything back at the base set. A kernel built with LLVM would then drag the userspace driver into the LLVM package set, which does not provide all of its dependencies today. Building the userspace side outside the kernel's package set is what keeps that path open, and `pkgs.nvidiaPackages` is that set.

Based on #519313.

## Task list
- [x] Create a scope instead of using passthru to expose tools
  - [x] Switch to scope
  - [x] Provide a set of userspace tools that are not bound to a specific Linux kernel version
  - [x] Modify the corresponding module

`nvidiaPackages.<branch>` is an attribute set rather than a derivation. `.driver` holds the driver, the userspace tools are siblings, and `mod` and `open` are only present under `linuxPackages`. The branch also carries `.branch` and `.version`, the unpacked installer as `.installer`, and `.installer32` where the 32-bit libraries come from a separate archive.

The driver packages are in `pkgs.nvidiaPackages`; `pkgs.linuxPackages.nvidiaPackages` builds the same driver derivations with the same branch layout.

`out`, `bin`, `firmware` and `lib32` warn and return `.driver.<name>`. A name the driver lacks stays absent, so selecting it fails like any missing attribute. `legacy_340`, `legacy_390` and `legacy_470` have no `firmware`, and no branch has `lib32` on a host that builds no i686, such as aarch64. `modsrc` throws. The removed names exist only while `config.allowAliases` is on.

The userspace branches are built from `pkgs.nvidiaPackages`; the kernel modules are built from `linuxPackages.nvidiaModules`, a path that exists for the release walk. The removed names above are not jobs.

`hardware.nvidia.package` is a branch. The kernel module moved to `hardware.nvidia.kernelModules`, which follows `package` and `hardware.nvidia.open`. The `nvidia_x11*` and `nvidia_dc` names under `linuxPackages` moved into the `config.allowAliases` block and warn with the new location. The `*_open` entries go through `lib.mapNullable`, so a branch without open module sources gives `null` there instead of a warning alias.

The installer is unpacked once, in its own derivation, and both the userspace build and the proprietary kernel module build read that tree instead of each unpacking the archive or fetching a separate one.

The packages and modules that read the driver, a kernel module or a tool from the old package are updated in the last commit, so the branch change can be reviewed apart from them. Release notes for this step are in `nixos/doc/manual/release-notes/rl-2705.section.md` and `doc/release-notes/rl-2705.section.md`.

Disclosure: drafted with assistance from omp (DeepSeek V4.1 Flash and Space Bunny Alpha), recorded in the commits as `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking. This PR adds breaking package notes to both release-note files.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570177
base-commit: e81fbda5611f2dd060786e13fd2d4d782741167c
