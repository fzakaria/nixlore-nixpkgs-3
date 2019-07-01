From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave and Chromium unresponsive : possibly graphical issue
Date: Mon, 01 Jul 2019 00:39:44 +0000
Message-ID: <63968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63968
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Both Brave and Chromium browsers will randomly become unresponsive for me. I suspect that it is a graphical failure because I get that classic "burn" effect when any other windows overlap it and are moved (OG windows users might know what I'm talking about here). I know that Brave and Chromium share large sections of a code-base so I'm unsurprised that the issue effects both.

### Steps to reproduce

```nix
# /etc/nixos/configuration.nix
{ config, pkgs, ... }:
{
    # ....

  hardware.enableAllFirmware = true;

  services = {
    # X11 and WMs
    xserver = {
      enable = true;
      layout = us;
      exportConfiguration = true;
      videoDrivers = ["nouveau"];
      dpi = myDpi;
      xrandrHeads = [ 
        "HDMI-1" {
          output = "DP-3";
          monitorConfig = ''Option "PreferredMode" "1920x1080"'';
        }
        "DVI-D-1"
      ];
    };
  };

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "ohci_pci"
    "ehci_pci"
    "usb_storage"
    "sd_mod"
  ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.blacklistedKernelModules = [ "radeon" "amdgpu" ];

# ...

}
```

## Technical details

```sh
λ nix-shell -p nix-info --run "nix-info -m"                   
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.52, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(camus): `"home-manager, nextbookit, nixos-mio"`
 - channels(root): `"home-manager, nixos-19.09pre183832.20b993ef2c9, nixos-hardware, nixos-stable-18.09.2574.a7e559a5504"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63968
