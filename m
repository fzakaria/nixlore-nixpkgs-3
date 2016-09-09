From: "devoid" <devoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't control kernel module load order
Date: Fri, 09 Sep 2016 19:56:10 +0000
Message-ID: <18473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18473
X-GitHub-Login: devoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**:
I would like to make sure that the kernel modules 'pci_stub' and 'vfio_pci' are loaded and initialized before 'nvidia' and it's kin. Setting the oder in `boot.kernelModules' seems to have no affect.

http://nixpaste.lbr.uno/II3eDmPW

**Version info**:
`nixos-version`
16.03.1287.6ac7ffd (Emu)

`nix-env --version`
nix-env (Nix) 1.11.2

**Relevant configuration**:

`/etc/nixos/configuration.nix` (truncated)

```
  # ... snip ...
  boot.kernelModules = [
    "pci_stub"
    "vfio"
    "vfio_iommu_type1"
    "vfio_pci"
    "nvidia"
    "nvidia_uvm"
  ];

  #boot.blacklistedKernelModules = [ "nouveau" "nvidia" ];

  boot.extraKernelParams = [
    "intel_iommu=on"
    "vfio_iommu_type1.allow_unsafe_interrupts=1"

    # Add GTX 1080 to vfio-pci
    "pci-stub.ids=10de:1b80,10de:10f0"
    "vfio-pci.ids=10de:1b80,10de:10f0"

    "kvm.allow_unsafe_assigned_interrupts=1"
    "kvm.ignore_msrs=1"

  ];
  # ... snip ...
  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;
    layout = "us";
    videoDrivers = [ "nvidia" ];

    displayManager.slim.enable = true;

    desktopManager = {
      gnome3.enable = true;
      default = "gnome3";
    };

  };

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18473
