From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Wed, 23 Sep 2026 14:47:29 +0000
Message-ID: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260923144729.ELEOrZwHRlAQZ7OumPRf_-x1neVGodrn5Gald5ZwlcQ@z>

## Review stack

This is one of three PRs that go together. All three target `master`, so each
PR includes the commits from the ones below it:

1. [#566223](https://github.com/NixOS/nixpkgs/pull/566223): fetch the open kernel module sources from NVIDIA, and move `nvidia-modprobe` into `nvidiaPackages`
2. [#519313](https://github.com/NixOS/nixpkgs/pull/519313): move the driver derivation into binaries.nix, and find `nvidia-settings` data via XDG
3. [#570177](https://github.com/NixOS/nixpkgs/pull/570177): build each driver in a scope, and expose the userspace tools without a kernel

This PR is 1 of 3.

Breaking changes in this step: `pkgs.nvidia-modprobe` is now a warning alias;
`mkDriver` requires `modprobeSha256`; a custom `openSha256` has to be recomputed
because the fetch strips `.github` and `CHANGELOG.md` before hashing. The
remaining breaking changes are in step 3.

This PR adds NVIDIA's site as an alternative source for the open kernel module:
the GitHub archive is the first URL, the NVIDIA-hosted tarball is the fallback,
and one hash covers both.
`nvidia-modprobe` has moved into the driver's branch, so you can get one matching your driver's version, and the NixOS module uses it for its udev rules.
This PR also adds a hash-verification script (`maintainers/scripts/nvidia-source-hashes`) and a README (`pkgs/os-specific/linux/nvidia-x11/README.md`) to help obtain and verify the hashes.

Release notes: the `nvidia-modprobe` alias is in
`doc/release-notes/rl-2705.section.md`; the `mkDriver`/`modprobeSha256` and
`openSha256` entries are in `nixos/doc/manual/release-notes/rl-2705.section.md`.

Disclosure: drafted with assistance from omp (DeepSeek V4.1 Flash), recorded in
the commits as an `Assisted-by:` trailer.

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
  - [x] Package update: when the change is major or breaking. The `nvidia-modprobe` entry is in `doc/release-notes`.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant. The `mkDriver`/`modprobeSha256` and `openSha256` entries are in `nixos/doc/manual/release-notes`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566223
base-commit: e65348fc760aa5b070e0ad0081c16b6b6a27d39d
