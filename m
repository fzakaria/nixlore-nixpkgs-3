From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Tue, 31 Mar 2020 16:12:29 +0000
Message-ID: <61718.c606726151@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-606726151
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested in a VM, starting with the following config:

```
{ config, pkgs, ... }: {
  imports = [ ./hardware-configuration.nix ];
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
  };
  boot.efi.canTouchEfiVariables = true;
  system.stateVersion = "19.09";
}
```

- Installing 19.09 (grub 2.02)
- Booting said 19.09
- Upgrading to 20.03beta (`nix-channel --add https://nixos.org/channels/nixos-20.03 && nixos-rebuild boot --upgrade`)
- Rebooting
- Going back to 19.09 with grub installed as removable (add `efiInstallAsRemovable = true;` and remove `canTouchEfiVariables`, `rm -r /boot/* && nix-channel --rollback && nixos-rebuild boot`)
- Rebooting
- Going to 20.03beta again (`nixos-rebuild boot --upgrade`)
- Rebooting

tl;dr, I've been unable to reproduce this. @ZerataX do you still have this problem if you upgrade to the beta or unstable again?
