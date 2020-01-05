From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtIO SCSI kernel module not detected by nixos-generate-config
Date: Sun, 05 Jan 2020 12:16:06 +0000
Message-ID: <76980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76980
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing NixOS in a VirtualBox VM using a VirtIO disk device, `nixos-generate-config` does not include the `virtio_scsi` kernel module in the `boot.initrd.availableKernelModules` setting, rendering the resulting system unbootable.
In the live system, this kernel module is loaded (verified with `lsmod | grep virtio`).

The module is also not detected when running nixos-generate-config from the resulting VM, meaning that the system would be rendered unbootable when the hardware config is regenerated (e.g. to detect newly added hardware).

**To Reproduce**
Steps to reproduce the behavior:
1. Configure a new VM with an empty disk connected via a VirtIO interface
2. Install using the latest NixOS installation ISO, using `nixos-generate-config` to generate the initial config.
3. Try to reboot into the installed system, stage 1 will hang because the root filesystem cannot be found.

Or, easier:
1. Run `nixos-generate-config --show-hardware-config --no-filesystems` from within a VirtualBox VM with the root filesystem on a VirtIO disk.
2. Observe that the `virtio_scsi` kernel module is not included in the `boot.initrd.availableKernelModules` setting.

**Expected behavior**
The `virtio_scsi` kernel module should be added to the `boot.initrd.availableKernelModules` setting by `nixos-generate-config`.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.90, NixOS, 19.09.1629.ce54d9601ea (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76980
