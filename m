From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux VFIO modules
Date: Thu, 31 Jan 2019 18:13:10 +0000
Message-ID: <55007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55007
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`VFIO` and `VFIO_PCI` should be included in the kernel by default, or at least, there should be an easier option of including them than this, which also silently fails to recompile on non-initial upgrade:
```nix
{ lib, pkgs, ...}:
{
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (lib.const (super: {
    kernel = super.kernel.override {
      extraConfig = ''
        VFIO y
        VFIO_PCI y
      '';
    };
  }));
}
```
The reason `VFIO` and `VFIO_PCI` should be included is that it is a saner, easier, and less error-prone way of ensuring that your passed-through GPU is binded to the VFIO drivers first rather than modprobe config.
You can do this: `vfio-pci.ids=10de:13c2,10de:0fbb`
See: https://wiki.archlinux.org/index.php/PCI_passthrough_via_OVMF#With_vfio-pci_built_into_the_kernel

### Steps to reproduce
N/A

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.5, NixOS, 19.03pre167858.f2a1a4e93be (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre167858.f2a1a4e93be, nixpkgs-19.03pre166583.872502aa56b"`
 - channels(okina): `"nixos-19.03pre166449.be445a9074f, nixpkgs-19.03pre166583.872502aa56b"`
 - nixpkgs: `/home/okina/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55007
