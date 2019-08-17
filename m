From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 17 Aug 2019 00:06:54 +0000
Message-ID: <63720.c522185603@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-522185603
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get nixos fully booting on my new pi4 (and am posting this from it!). I built this fork of the rpi kernel before it was merged: https://github.com/raspberrypi/linux/pull/3144. Compile with `bcm2711_defconfig`. Beyond that, I had to make the following changes:

* Update wireless firmware.
* Add a derivation to build `armstub8-gic.bin`. Tbh, I don't actually know what this does, except that it won't boot without it :p
* Update `nixos/system/boot/loader/raspberrypi` to a) build and copy `armstub8-gic.bin`, and b) add the corresponding `enable_gic=1` and `armstub=armstub8-gic.bin` lines to `config.txt`.

Right now, the most obvious deficits you can read about in e.g. the gentoo build, of sd cards, wifi, and RAM not working, are no longer an issue.

Beyond that, it seems like a pretty standard aarch64 build (though it's the first one I've done). I did not look into the sdcard image builder. (I did some messy hack for running the activation script on the chroot'd x86_64 host instead)

I'll try to do a more proper writeup, and make pull reqs for the nixos modules needed over the weekend.
![nixos-rpi4](https://user-images.githubusercontent.com/5722198/63203966-f631f600-c08a-11e9-9a43-b38f440dc316.png)
