From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vfio: init module
Date: Mon, 05 Oct 2026 13:49:35 +0000
Message-ID: <570521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570521
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005134935.xhlUcabYRAbVfcFdsRsrz6y_w0jSzh7J-tj3vHYsyPs@z>

Adds a NixOS module for configuring [PCI device passthrough using VFIO](https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF).

The new `virtualisation.vfio` module:
   - [Loads](https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF#mkinitcpio) the required VFIO kernel modules;
   - [Binds](https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF#Binding_vfio-pci_via_device_ID) configured PCI vendor/device IDs to `vfio-pci`;
   - Optionally [includes](https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF#modprobe.d) VFIO modules in the initrd;
   - [Configures](https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF#modprobe.d) soft dependencies so specified host drivers load after `vfio-pci`;

The module is crafted based on the linked Arch wiki page.

The NixOS VM test uses QEMU’s [`pci-testdev`](https://www.qemu.org/docs/master/specs/pci-testdev.html) with an emulated IOMMU to verify the correct loading of the kernel modules and the binding of the device to `vfio-pci`.

I also tested the module on my own system and I am currently using it for passthrough of my laptop's discrete GPU to a QEMU VM.

### AI usage
I wrote the full module and test by hand. I asked an LLM to review the changes, which resulted in minor changes (mostly spelling).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570521
base-commit: c6a48cedbf9e3717ab1d0d4a8341e8df7a766973
