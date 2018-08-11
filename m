From: "twashing" <twashing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootable NixOS ISOs not working (18.03.132847)
Date: Sat, 11 Aug 2018 05:08:40 +0000
Message-ID: <44888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44888
X-GitHub-Login: twashing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to make a bootable NixOS Installation USB stick. I followed the ["Burning" to USB drive](https://nixos.wiki/wiki/NixOS_Installation_Guide) section, in the NixOS Installation Guide. Both the graphical and minimal iso(s) fail when I try to write the iso to my USB. 

## Steps to reproduce

I tried to make the bootable USB from both my MacOS and a Ubuntu linux systems, following the guide. Both approaches fail in the same way. I tried both of these commands to write the graphical (and minimal) iso(s). And both resulting USB sticks fail. 

**A)** When `dd` has finished, I simply reboot with the inserted USB stick and enter the boot loader. From there, I select the USB stick as a boot launch medium. 

**B)** From there, I'm immediately exited, out of the boot process without any error message. I simply immediately placed back in the boot loader. 

```
sudo dd if=~/Downloads/nixos-graphical-18.03.132847.aec217852f2-x86_64-linux.iso of=/dev/sda
sudo dd bs=1024 status=progress if=~/Downloads/nixos-graphical-18.03.132847.aec217852f2-x86_64-linux.iso of=/dev/sda
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44888
