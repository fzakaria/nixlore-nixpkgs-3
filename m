From: "trayres" <trayres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] microsandbox: init at 0.8.7
Date: Thu, 31 Dec 2026 03:16:42 +0000
Message-ID: <609692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609692
X-GitHub-Login: trayres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231031642.kjNgBAO1ESh-4J9keSL5spHjeD2WTbIbs86AaoKPMZA@z>

Adds [microsandbox](https://github.com/superradcompany/microsandbox) (`msb`) at v0.8.7 — self-hosted microVM sandboxes powered by libkrun.

### Packaging notes

- **Private `libkrunfw-msb` (`pkgs/by-name/mi/microsandbox/libkrunfw.nix`)**: `microsandbox` requires its own fork (`superradcompany/libkrunfw`, v5.6.1 / Linux 6.12.118) rather than upstream `pkgs.libkrunfw` (`libkrun/libkrunfw`, v5.5.0 / Linux 6.12.91), as it bundles custom guest kernel drivers/patches for live CPU/memory resize (`virtio_msb_cpu`, `virtio-mem`), guest metrics and synchronous MMIO panic reporting (`virtio_msb_metrics`), and x86 `krun.poweroff=i8042`. Because almost all derivation attributes differ from upstream `pkgs.libkrunfw` and `microsandbox` is its sole consumer, it is kept private in this directory and exposed via `passthru.libkrunfw-msb`.
- **Static guest agent (`agentd`)**: Built separately with `pkgsStatic.rustPlatform.buildRustPackage` so it is a statically linked musl ELF binary suitable for injection into arbitrary Linux guest rootfs images, and embedded into `msb` at build time via `embed-binaries` + `MSB_EMBED_AGENTD_PATH` (with `download-binaries` disabled for sandbox purity).
- **Wrapper**: `msb` is wrapped with `--set-default MSB_LIBKRUNFW_PATH` so it works out of the box while allowing user overrides.

### AI disclosure

Per the Nixpkgs Automation/AI policy: an LLM coding assistant (Cline) was used to help draft and iterate on these Nix expressions. I reviewed the expressions, verified formatting (`nixfmt`), and built and tested the package locally (`nix-build` and `nixpkgs-review`). I saw several other attempts to get microsandbox packaged into Nixpkgs, but wanted one that built from source. 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609692
base-commit: 7049159d32b132bf6108466467509a6f581a7785
