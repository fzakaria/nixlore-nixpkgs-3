From: "twashing" <twashing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Sat, 11 Aug 2018 04:46:32 +0000
Message-ID: <38116.c412250583@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-412250583
X-GitHub-Login: twashing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clayt0nk I'm having a similar problem when I try to make a bootable NixOS USB stick. I followed the ["Burning" to USB drive](https://nixos.wiki/wiki/NixOS_Installation_Guide) in the NixOS Installation Guide. Both the graphical and minimal iso(s) fail when I try to write the iso to my usb. 

 I tried both of these commands to write the graphical (and minimal) iso(s). Both resulting USB sticks simply immediately exit out of the boot process without any error message. Just jumping back to the boot loader. 

What did you mean by `"... do a sync before removing the USB"`? What extra command did you do?

```
sudo dd if=~/Downloads/nixos-graphical-18.03.132847.aec217852f2-x86_64-linux.iso of=/dev/sda
sudo dd bs=1024 status=progress if=~/Downloads/nixos-graphical-18.03.132847.aec217852f2-x86_64-linux.iso of=/dev/sda
```
