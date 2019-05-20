From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Mon, 20 May 2019 09:28:25 +0000
Message-ID: <61718.c493909120@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-493909120
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi  gnidorah,
I recently had the same issue.

A `nixos-rebuild switch` failed with some error about a full filesystem.
In my case the cause was a full [efivars](https://wiki.archlinux.org/index.php/Unified_Extensible_Firmware_Interface#UEFI_variables) partition. This left me a broken boot like you have.

See https://github.com/NixOS/nixpkgs/issues/27821 for more info.

This is how I restored my system:
* Put the [NixOS installer](https://nixos.org/channels/nixos-19.03) on a usb stick
* Boot into the NixOS installer
* [`rm /sys/firmware/efi/efivars/dump-*`](https://wiki.archlinux.org/index.php/Unified_Extensible_Firmware_Interface#UEFI_variables) (don't delete anything else in that directory)
* Reboot again into the NixOS installer
* Mount your partitions to the correct locations in `/mnt/`
* `nixos-enter`
* `echo 'nameserver 8.8.8.8' >> /etc/resolv.conf` to fix network access.
* `nixos-rebuild boot --install-bootloader` (`install-bootloader` might be optional, no idea)
* This command should complete successfully.
* `reboot`

This is all I had to do. However, for now I also disabled `boot.loader.efi.canTouchEfiVariables` which was initially set by `nixos-generate-config`. I have no idea what this setting does when enabled. It might be related.

I hope this helps,
Tom
