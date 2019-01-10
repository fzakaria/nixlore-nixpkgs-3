From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 10 Jan 2019 23:04:02 +0000
Message-ID: <22014.c453291472@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-453291472
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my current setup of NixOS on USB has so far always booted successfully. With the NixOS install image flashed to the same USB I am unable to boot at all ("unable to get device descriptor (error -110)") unless I plugin additional USB devices (in which case it randomly succeeds in booting). So I guess that for some reason something in my current setup helps with successfully booting.

Anyway, for me the problem is solved, at least for now. But I can provide additional info if that would be of any use.

> Additionally, you should keep only the ext4 partition marked as bootable in a setup where you don't keep kernels and initrds in the FAT /boot partition. This is used by u-boot, once started, to determine whether it can or not look into that partition to find the files it will read to boot (here the extlinux config files).

As I understand it (partly based on https://github.com/NixOS/nixpkgs/issues/51924) the Raspberry Pi booting process reads the FAT partition, which in my case then triggers u-boot to start. So for this reason should it not be marked as bootable?
