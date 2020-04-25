From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Sat, 25 Apr 2020 12:55:54 +0000
Message-ID: <61718.c619375653@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-619375653
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saggzz sorry about that! Do you have either or both of `canTouchEfiVariables` or `efiInstallAsRemovable` set?

As for reinstalling: you don't have to do a totally fresh install. You can boot the installation ISO, mount the filesystems, and run `nixos-install`. It will rebuild the system profile and set up the bootloader etc. without wiping anything. If you pass `-I nixpkgs=channel:nixos-20.03` it should directly install NixOS 20.03, even from the 19.03 installer image. The one thing you may need to do after installation is make sure that the channel is set correctly (`sudo nix-channel --add https://nixos.org/channels/nixos-20.03 nixos && sudo nix-channel --update`) so that you don't accidentally downgrade later.

EDIT: you can also get a shell in the initramfs to try and mount your root filesystem manually by passing `boot.shell_on_fail` on the kernel command line. Then you can try and enter the system by pressing f at the prompt and then using the following commands:
```
mount /dev/sda2 /mnt-root # substitute device name as appropriate
exec switch_root /mnt-root /nix/var/nix/profiles/system/init
```
