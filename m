From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbootable Grub + EFI configuration after nixos-rebuild switch
Date: Tue, 03 Apr 2018 04:04:44 +0000
Message-ID: <38364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38364
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I installed NixOS on my new Thinkpad X1 Yoga (3rd generation) using systemd-boot initially, but need GRUB2 for some of the customization hooks it has (e.g. extra initrd). After enabling grub, I rebooted to see the splash screen and chose the NixOS boot entry. However, after hitting enter, I'm presented with a splash screen and it appears to hang.

When I forced grub to use text mode, I can see "Booting a command list" and a couple newlines, but no output from the kernel. I tried appending `nomodeset` to the kernel line in the grub editor, but the symptoms didn't change.

More specifically, I took these lines
```
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
```

and changed them to

```
  # Use the GRUB 2 boot loader
  boot.loader.grub = {
    enable = true;
    version = 2;
    device = "nodev";
    efiSupport = true;
    gfxmodeEfi = "text";
    gfxmodeBios = "text";
  };
  boot.loader.efi.canTouchEfiVariables = true;
```

My other boot-related configuration is as follows:
```
  boot.initrd.luks.devices = [
    {
      name = "lvm";
      device = "/dev/disk/by-uuid/5fbee728-b607-45f1-a17c-cb4ad8b59bac";
      preLVM = true;
      allowDiscards = true;
    }
  ];
  boot.initrd.availableKernelModules = [
    "aes_x86_64"
    "aesni_intel"
    "cryptd"
  ];
  boot.kernelModules = [
    "iwlmvm"
  ];
```

### Steps to reproduce

I was able to boot a previous generation using a systemd-boot entry left over in my EFI boot menu. So, that all seems to be intact. It must be something about the grub configuration generated.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3205.12512f25e9e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38364
