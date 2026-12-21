From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_7_4: init at 7.4
Date: Mon, 21 Dec 2026 01:46:01 +0000
Message-ID: <605308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605308
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221014601.aIkZ43FXd-08q-bRLSIAAeiDk4ZzBf0ylPTKwWLXCOc@z>

Some things to consider:

1. We should wait until the tarball is actually released. The hash here is computed in the following way:
```bash
git clone --no-checkout --depth 1 --branch v7.4 https://github.com/torvalds/linux linux
git -C linux archive --prefix linux-7.4/ v7.4 | xz -6e > linux-7.4.tar.xz
```
2. Consider the new Kconfig options:
  - [FUSE_VDAX](https://github.com/torvalds/linux/blob/v7.4/fs/fuse/Kconfig#L43): renamed from FUSE_DAX, which was on by default while FUSE_VDAX is disabled by default
  - [PNFS_BLOCK_LAYOUT](https://github.com/torvalds/linux/blob/v7.4/fs/nfs/Kconfig#L127): no longer part of PNFS_BLOCK and now defaults to off
  - [BT_HCIBTUSB_QCOM](https://github.com/torvalds/linux/blob/v7.4/drivers/bluetooth/Kconfig#L93): new; bluetooth on Qualcomm QCC2072
  - [LEDS_TRIGGERS_HW_CHANGED](https://github.com/torvalds/linux/blob/v7.4/drivers/leds/trigger/Kconfig#L12): not sure if we should enable this, we enable LEDS_BRIGHTNESS_HW_CHANGED
  - [NET_9P_VSOCK](https://github.com/torvalds/linux/blob/v7.4/net/9p/Kconfig#L35): 9p over vsock

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605308
base-commit: e271bc1fecdff8ae29b76bbeaff565badf750ea0
