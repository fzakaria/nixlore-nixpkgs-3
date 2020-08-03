From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 03 Aug 2020 17:50:38 +0000
Message-ID: <63720.c668157274@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-668157274
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried @jbaum98 's PR that fixes /boot/old taking too much space for me. Seems to work well!

I also tried the rpi-eeprom-update linked here: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-647893093 I managed to upgate the firmware to the newest STABLE (Jun 15) that supports USB boot. (You need to change the version of the Nix expression.) However, taking the MicroSD card off and trying to boot purely from USB, still doesn't work for me.

Here's the error message:
```
start4.elf: is not compatible
USB_MSD boot requires never software
```
Edit: an image.
![IMG_20200804_024042__01](https://user-images.githubusercontent.com/2675542/89211911-8307f380-d5fd-11ea-920c-7ee3b429c1ec.jpg)


Re-inserting the MicroSD card allows me to boot.
It seems that rpi-eeprom-update doesn't update the binaries in `/boot` and something else needs to do that. It's quite clear that something else is here: https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/system/boot/loader/raspberrypi ...but on a cursory look I'm not sure where does it specify the version and fetch the package? I guess that I need to match the versions with the firmware.

(Edit: Oops, it occurred to me that the image written on the USB SSD drive might be simply old. I'll try and update it.)
