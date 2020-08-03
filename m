From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 03 Aug 2020 18:14:59 +0000
Message-ID: <63720.c668168606@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-668168606
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the firmware package that contains the bootloader is here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/firmware/raspberrypi/default.nix 

According to the EEPROM repo, version BETA 2020-06-12 requires a new version of start.elf binary: https://github.com/raspberrypi/rpi-eeprom/blob/master/firmware/release-notes.md#2020-06-12-improve-support-for-powered-usb-sata-devices---beta

The newest version of the binary provided by Nix is 1.20200601. I think that this might not be new enough, since in the 2020-06-12 update they said that the compatible bootloader will be distributed in few day's time, so something newer than 2020-06-12 is required.
