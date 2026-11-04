From: "ksio2124" <ksio2124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ubootRock64{,v2}: avoid initrd overlap with large kernels
Date: Wed, 04 Nov 2026 22:28:47 +0000
Message-ID: <583349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583349
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104222847.SDBRESjwi5Yzw1WoVxmXuZHW-frblqDsEOlDop-F5iE@z>

## Description of changes

Fix the default U-Boot load addresses used by `ubootRock64` and `ubootRock64v2` when a large NixOS kernel overlaps the initrd.

On a ROCK64 v2 with 4 GiB RAM, `ubootRock64v2` 2026.10 and NixOS (Linux 6.18.60) failed before Linux started:
```text
Moving Image from 0x2080000 to 0x2200000, end=0x6800000
ERROR: RD image overlaps OS image (OS=2200000..6800000)
```
This PR updates `pkgs/misc/uboot/rock64-load-addresses.patch` to align `include/configs/rk3328_common.h` with the upstream `ENV_MEM_LAYOUT_SETTINGS` already used by `rk3399` (commit `ddb3d7e635c4`) and `rk35xx` (commit `69b73877f02c`):

- `scriptaddr=0x00c00000` (was `0x00500000`)
- `pxefile_addr_r=0x00e00000` (was `0x00600000`)
- `kernel_addr_r=0x02000000` (was `0x02080000`)
- `kernel_comp_addr_r=0x0a000000` (was `0x08000000`)
- `kernel_comp_size=0x8000000` (was `0x2000000`)
- `fdt_addr_r=0x12000000` (was `0x01e00000`)
- `fdtoverlay_addr_r=0x12100000` (was `0x01f00000`)
- `ramdisk_addr_r=0x12180000` (was `0x06000000`)

This gives 128 MiB for the kernel image (`0x02000000..0x0a000000`) and 128 MiB for the compressed kernel buffer (`0x0a000000..0x12000000`), while keeping `fdt_addr_r`, `fdtoverlay_addr_r`, and `ramdisk_addr_r` cleanly above and below 512 MiB. The patch is attached only to `ubootRock64` and `ubootRock64v2`; other RK3328 packages retain their defaults.

### Upstream status

Sent upstream to `u-boot@lists.u-boot-project.org` (passed `scripts/checkpatch.pl` with 0 errors / 0 warnings):
- Subject: `[PATCH] rockchip: rk3328: expand space for decompressed kernel`
- Message-ID: `<20261230030118.418535-1-jack@ksio2124.com>`
- Cc: Quentin Schulz (`u-boot@0leil.net`), Tom Rini (`trini@konsulko.com`), FUKAUMI Naoki (`naoki@radxa.com`), Kever Yang (`kever.yang@rock-chips.com`)

### Validation

- **Hardware-tested:** Rebuilt U-Boot `2027.01-rc5` with this exact patch (666 MT/s `ubootRock64v2` DDR timing) on a 4 GiB ROCK64 v2 booting NixOS (Linux 6.18.60) cleanly with no overlap error.
- **Cross-build verified on nixpkgs `2026.10` (`x86_64-linux` → `aarch64-linux`):** Built with this exact patch applied to `ubootRock64v2` (and `ubootRock64` with 933 timings); verified the new addresses are present and old defaults absent in `u-boot.itb`. *(The rebuilt `2026.10` binary itself has not been separately flashed; hardware boot testing was on `2027.01-rc5` with the same patch.)*
- Note: Existing saved U-Boot environments (`CONFIG_ENV_IS_IN_MMC=y`) override compiled-in defaults; test with `env default -a` at the U-Boot prompt if needed.

Automation disclosure: OpenAI Codex (GPT-6) assisted with the initial investigation, patch, and build validation; Antigravity assisted with aligning the patch to `rk3399`/`rk35xx`, upstream submission formatting, and updating this PR description. Human reviewed and hardware-tested on ROCK64 v2.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (cross-compilation to aarch64-linux)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality (hardware-tested on 4 GiB ROCK64 v2 with U-Boot `2027.01-rc5` + NixOS Linux 6.18.60)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583349
base-commit: 0fadf7170c8dfc352d0412c20b779c34ec3d8907
