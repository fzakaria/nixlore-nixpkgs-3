From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Black screen with amdgpu - AMD Radeon Pro WX3100
Date: Thu, 07 Feb 2019 17:35:42 +0000
Message-ID: <55407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55407
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to use an AMD Radeon Pro WX3100 as GPU in my NixOS system to replace the integrated GPU of my processor.
I use vfio to pass my first GPU (GTX1080) to a virtual machine. Everything works fine when using the integrated GPU, but as soon as I plug my monitors to the AMD GPU, the X Server refuse to detect any screens (and I do not get any tty).

I do not know if this is related to https://github.com/NixOS/nixpkgs/issues/54050 - but I'd suspect that it's not, as it is a different GPU generation (Vega 10 vs. Polaris 12) and as my setup never worked (I tested `linuxPackages_4_{18,19,20}`, where 4.20 is taken from `unstable`).

To get the Setup without the WX3100 running, I had to apply the `add-acs-overrides` and the `i915-vga-arbiter` patches. For usable IOMMU group assignment, I will need to keep the `add-acs-overrides` patch, while the `i915-vga-arbiter` patch might not be required when using the WX3100.

```
    boot.kernelPatches = [
      { name = "add-acs-overrides";
        patch = pkgs.fetchurl {
          name = "add-acs-overrides.patch";
          url = "https://aur.archlinux.org/cgit/aur.git/plain/add-acs-overrides.patch?h=linux-vfio&id=6f5c5ff2e42abf6606564383d5cb3c56b13d895e";
          sha256 = "1qd68s9r0ppynksbffqn2qbp1whqpbfp93dpccp9griwhx5srx6v";
        };
      }
      { name = "i915-vga-arbiter";
        patch = pkgs.fetchurl {
          name = "i915-vga-arbiter.patch";
          url = "https://aur.archlinux.org/cgit/aur.git/plain/i915-vga-arbiter.patch?h=linux-vfio&id=6f5c5ff2e42abf6606564383d5cb3c56b13d895e";
          sha256 = "1mg06dmlsdzf9w6jy73izjpa8ma7yh80k48rjj6iq30qs4jw1d5g";
        };
      }
    ];
```

Even without these and the IOMMU disabled, I do not get any output on the WX3100,
but only on the GTX1080.

You can find the output of `journalctl` and `lspci -knn` [over here](https://gist.github.com/Amarandus/357d738f9329e006e0feae305905aa9f).

The relevant parts of my config can be found [here](https://gist.github.com/Amarandus/04aba28f65c9b608618404c2b80dca65).

I originally reached out for help [on reddit](https://www.reddit.com/r/NixOS/comments/abphe8/amd_radeon_pro_wx3100_x_not_starting/), but found no solution so far.
As the same kernel parameters work on an ubuntu 18.04 live system to get the 
WX3100 running, I suspect that this problem is not caused by the applied kernel 
patches.

### Steps to reproduce

 - Use the following components:
   - Asus ROG Strix Z270G (Chipset: [Z270](https://ark.intel.com/de/products/98089/Intel-Z270-Chipset))
   - NVidia GeForce GTX1080 in the top PCIe Slot (Needs two slots)
   - AMD Radeon Pro WX3100 in the third PCIe Slot
 - Add `amdgpu` to the video drivers list:
   - `services.xserver.videoDrivers = [ "amdgpu" "intel" ]`
 - Enable IOMMU (VT-d) and bind the GTX1080 to `vfio-pci`
   - `boot.kernelParams = [ "intel_iommu=on" "intel_iommu=igfx_off" "vfio-pci.ids=10de:1b80,10de:10f0" ]`
 - Rebuild, reboot and look at a screen that stays black
 
The machine is still reachable over SSH.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.6, NixOS, 18.09.2108.8008d0bbc69 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2108.8008d0bbc69, unstable-19.03pre168320.2d6f84c1090"`
 - channels(richard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55407
