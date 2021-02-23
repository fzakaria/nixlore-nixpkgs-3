From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Tue, 23 Feb 2021 18:11:00 +0000
Message-ID: <63720.c784399017@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-784399017
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eeprom already upgraded (the September version). The first partition must be the one with the firmware, yes. But technically the /boot can stay in an other partition if everything is cleartext like in the default image

I still can't get it to work. I can create a usb key that boots with GPT. basically it's just:
* erase various fileystem signatures and partitions
* create gpt, first partition in `ef00` in vfat
* create second partition `8300` and dump there the installation partition

this boots with my 8G usb key, it does not with my 4TB hd. I get a load of "gpt partition table header signature is wrong"

I tried erasing all gpt/mbr signatures multiple times and my laptop never warns of gpt errors with any tool on those disks.

I think everybody is using u-boot with nixos/raspberry, it's the last stage before the kernel loading (file `u-boot-rpi4.bin` in the firmware directory)

After a while of trying to boot via network I get a u-boot prompt, and I tried with the files from the installation image.

I'll open an other ticket, it's probably wrong to hijack this thread
