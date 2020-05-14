From: "caseyhoward" <caseyhoward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 14 May 2020 19:41:52 +0000
Message-ID: <63720.c628848322@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-628848322
X-GitHub-Login: caseyhoward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@santicalcagno I think you're right that it has to do with the boot since there is nothing mounted at /boot. When I first ssh into the raspberry pi the /etc/nixos directory is empty. The first thing I tried was copying the sd-card.nix used to build the image to /etc/nixos/configuration.nix. It works fine when I make changes and run `nixos-rebuild switch` but like stated earlier, the changes aren't persisted on reboot.

Where are you getting a hardware-configuration.nix from? If I run `nixos-generate-config` it gives me some stuff that doesn't work. I get the error "You must set the option ‘boot.loader.grub.devices’ or 'boot.loader.grub.mirroredBoots' to make the system bootable." There are no boot partitions on my SD card though.

Anyway, I think my main confusion is the going from generating an SD card (which the linked project does make trivial) to being able to treat my raspberry pi like a normal NixOS install. There is no mention of that in the wiki, just how to generate the SD card. I supposed I could use the raspberry pi to build the new image (instead of relying on QEMU) then copy it back to another machine, use that machine to reflash the raspberry pi SD card, then boot the raspberry pi back up, but that's pretty tedious.

I should also mention I'm using a raspberry pi 4 btw and using the sd-image-raspberrypi4.nix module.
