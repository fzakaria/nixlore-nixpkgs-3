From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Mon, 30 Nov 2015 15:10:19 +0000
Message-ID: <11276.c160656372@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160656372
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess: Your device is [explicitly blacklisted](https://github.com/torvalds/linux/commit/9a9324d3969678d44b330e1230ad2c8ae67acf81) in kernel 4.1 or newer. Try setting `boot.kernelPackages = pkgs.linuxPackages_4_1` and see if the problem persists. It may be easier to switch to the unstable channel if you need to compile stuff: `nix-channel --add https://nixos.org/channels/nixos-unstable nixos`.

@aaronlevin if you still have an X250 with Debian around, check if the backports kernel has the same issue (`apt-get -t jessie-backports install linux-image-amd64`). Jessie and 14.04 are both kernel 3.16, while 15.09 is 3.18. Could you also try booting 4.2 or newer with `libata.force=noncqtrim` instead of `libata.force=noncq`.

If you are on stock BIOS still, I recommend upgrading. These are first generation Broadwells after all. Download the (Windows) ISO-based installer (n10ur08w.exe IIRC) from Lenovo, extract the .iso with `innoextract`, convert to image with [geteltorito.pl](http://userpages.uni-koblenz.de/~krienke/ftp/noarch/geteltorito/) and dd onto USB stick. Instructions [here](http://www.thinkwiki.org/wiki/BIOS_Upgrade#Manually_creating_a_USB_Flash_drive_in_Linux).
