From: "arbywrk" <arbywrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux-firmware: pin WCN6855 amss version 3.6510.41
Date: Mon, 28 Dec 2026 20:40:10 +0000
Message-ID: <608652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608652
X-GitHub-Login: arbywrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228204010.VS8AAkfemT12RlQ91nFWyk2pBIlIKNNZpY-KhHDkEJ8@z>

The new binary version (3.6510.45) introduces a regression preventing the WCN6855 chip from initializing. Version 3.6510.41 works until the issue is resolved.

upstream revert: https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1485

Assisted-by: Claude Code (Claude Opus 5.6)

Once I updated to kernel 7.4.0 for the first time I experienced issues with the wifi on my Lenovo ThinkPad P16s Gen 1. I checked the logs in the journal and discovered that the driver failed with timeout error:
```shell
Dec 28 16:29:02 kernel: mhi mhi0: Wait for device to enter SBL or Mission mode
Dec 28 16:29:22 kernel: ath11k_pci 0000:02:00.0: failed to power up mhi: -110
```
As mentioned in the [commit](https://gitlab.com/kernel-firmware/linux-firmware/-/commit/d2f64daf) from the firmware update this change was meant to fix an issue 'with QCNFA765 on ThinkPad P14s Gen 5'. The tradeoff of my fix is that this fix is lost.

I used AI for guidance in this repository.

Fixes #608412

## Things done

After reverting and mixing and matching I found that the new kernel works with the old binary, I tested it on my device with an override in my config and it worked through a reboot, suspend and wake. After applying the fix I powered off to make sure the chip is properly restarted.

This fix should also be backported to 26.05 and 26.11.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608652
base-commit: d28f7d8403f37eb1fa777dd558d823e49e457ea1
