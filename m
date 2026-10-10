From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.4.0, switch to runtime-rs
Date: Sat, 10 Oct 2026 14:02:59 +0000
Message-ID: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010140259.k8YuIRpKrEm_YUfvH76FHFCnNk-8IYH02b01ygBQbnE@z>

Supersedes #571093. Since [4.0.0](https://github.com/kata-containers/kata-containers/releases/tag/4.0.0) upstream defaults to the Rust runtime (runtime-rs), and the Go runtime is deprecated.

- Updates kata-runtime 3.32.0 -> 4.4.0 ([changelog](https://github.com/kata-containers/kata-containers/releases/tag/4.4.0)).
- Builds `src/runtime-rs` with the standard cargo hooks (`-p runtime-rs`). The upstream Makefile is only used to generate and install the configuration files.
- qemu stays the default hypervisor. The built-in Dragonball hypervisor is built (`withDragonball`), and the cloud-hypervisor configuration points at `cloud-hypervisor`.
- Guest images, qemu, cloud-hypervisor and virtiofsd paths are set through the Makefile rather than patched in afterwards.
- On aarch64, the UEFI firmware is only set for qemu, and Dragonball uses `virtio-blk-mmio` for the root disk until kata-containers/kata-containers#13769 is released.
- The hardcoded `useradd`/`userdel`/`nologin` paths used by rootless mode point at `shadow`.
- OpenVMM is disabled, as the `openvmm` package is too outdated for it.

> [!NOTE]
> This PR was created with Claude (Sonnet 5.5 and Opus 5.5) and reviewed by me.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572500
base-commit: 8beae67cd6cfa4cae678a405d35cfea4c3ad31a6
