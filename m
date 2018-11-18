From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Sun, 18 Nov 2018 18:03:17 +0000
Message-ID: <35166.c439712547@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-439712547
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I believe there's a possible simplification here. Presently the image splits /boot (fat) and / (ext4), but uboot can read ext4. We could put only the RPi specific boot support files in a fat partition, and have /boot and / be the same ext4. This would require extending the ext4 image builder to allow including files outside of the nix store, but it's not hard, only fiddly. Then we can remove the section on the wiki about resizing it).

We can. See [NixOS on ARM#Disable use of /boot partition](https://nixos.wiki/wiki/NixOS_on_ARM#Disable_use_of_.2Fboot_partition).

So yeah, the image builder could be changed to do this instead. [Quoting](https://github.com/NixOS/nixpkgs/issues/22014) @dezgeg

> In retrospect, actually mounting the FAT partition at /boot was a bad idea... U-Boot can load the kernel+initrd+etc. just fine from the ext4 partition.

* * *

Re-reading your comment, the only thing I can see that's *problematic* with how images are built right now is how there is no depthcharge support for anything in NixOS. The *bring-your-u-boot* approach is working great I think, and hopefully will become less of an issue with [ebbr](https://github.com/ARM-software/ebbr/).
