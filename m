From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Tue, 12 Nov 2019 10:38:17 +0000
Message-ID: <63720.c552836497@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-552836497
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   I resolved this by explicitly mounting the “firmware” partition as /boot in my configuration, and re-switching twice (I don't recall why twice but once was not enough for some reason in my specific case).

Maybe some kind of race condition between mounting the filesystem and writing the files there (during the switch)...

> There might be more that I did but I recall the issue in my case being that due to the faulty mounts, Nix was writing bootloader information to a /boot folder on the main partition, while the Pi firmware was reading from the boot/firmware partition. The missed connection there between Nix and the Pi firmware caused the Pi to always boot as fresh no matter how many times I ran the rebuild.

Yes, that's something i saw as well. Thus the difficulty troubleshooting.
I had both a /boot filled in in the NIXOS_SD:/boot/{nixos,extlinux,...} disk and another in FIRMWARE:/boot (the image creation routine creates that partition with that label).

Reading back the documentation nixos-on-arm [1], the partition for /boot is named NIXOS_BOOT. So i renamed the `FIRMWARE` labelled one to that just in case. 
I also removed the NIXOS_SD:/boot one (manually and declaratively as well).

I'm not sure that solved my issue yet though (cmdline.txt did not seem to have moved during switch). In any case, thanks for the feedback ;)

[1] https://nixos.wiki/wiki/NixOS_on_ARM#NixOS_installation_.26_configuration
