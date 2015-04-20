From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Mon, 20 Apr 2015 20:35:32 +0000
Message-ID: <7406.c94562068@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-94562068
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg It just happens when grub configs are updated. There is no runtime autodetection for grub, afaik.

@lethalman I was worried that the redundant entries defining menu items, graphics settings, etc. would cause problems.

For now, I've just got each chainloading the other, so it doesn't matter which is installed to the MBR of /dev/sda. At first I thought I couldn't do this, because grub complained, I guess about using GPT partitions on a BIOS system. But all I needed to do was use grub-install --force. So far the 'less reliable' method grub cried about hasn't given me any trouble. I've manually installed grub to /dev/sda2 on NixOS and to /dev/sda4 for Ubuntu, and configured each system to install to the MBR of /dev/sda. Since grub-install really only needs to be run once, and doesn't need to change when grub configs are changed, I now just let whichever system wants to overwrite the MBR whenever its grub config changes. This happens every time I run nixos-rebuild, afaict, which seems right, and whenever an Ubuntu kernel or dkms module gets updated. This solution is a bit gross, but since I can still boot either system with the latest kernels available no matter what, I don't really care.

Here's the grub section of my configuration.nix file:

``` nix
  boot.loader.grub = {
    enable = true;
    version = 2;
    copyKernels = true; # copy kernels to /boot so hopefully other linuxes
                        # can detect them
    # Define on which hard drive you want to install Grub.
      device = "/dev/sda";
      extraEntries = ''
        menuentry 'Ubuntu' {
          insmod ext2
          set root='(hd0,4)'   # sda4. y u got dumb nums, grub?
        chainloader +1
      }  
    '';
  };
```
