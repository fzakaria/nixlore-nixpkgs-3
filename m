From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 26 Jul 2018 19:30:45 +0000
Message-ID: <22014.c408209503@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-408209503
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu, I've found out that with kernel 4.16 `lirc-rpi` is no longer supported. Instead there is a `gpio-ir` overlay which also doesn't need LIRC but instead directly registers as an input device which can be configured using `ir-keytable` which is much simpler and quicker in my opinion than setting up a new IR remote with LIRC.

For us however there are still a few hoops to jump through. Loading overlays using `dtoverlay=` in `/boot/config.txt` has to supported by the kernel (and/or U-boot?) which isn't the case for our mainline kernel. I believe with the Raspberry Pi kernel this should work, haven't tried it however.

What I did instead was to take the base device tree `bcm2837-rpi-3-b.dtb` and manually apply the `gpio-ir.dtbo` overlay using the `dtmerge` tool. I then put the resulting dtb file at `/boot/nixos/*-linux-4.17.8-dtbs/broadcom/` replacing the original dtb. To be able to use `dtmerge` though, the dtb/dtbo files need to be compiled with symbol names which in turn means that I had to use the original Raspberry Pi kernel sources and run `make DTC_FLAGS=-@ ARCH=arm dtbs` in order to get dtb/dtbo files which are ready to be used by `dtmerge`.

So, I don't know now what the progress is on having native overlay support in NixOS but if using U-Boot or configfs doesn't work out this may be an alternative.
