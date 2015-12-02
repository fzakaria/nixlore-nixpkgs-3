From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Wed, 02 Dec 2015 22:23:17 +0000
Message-ID: <11276.c161452925@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-161452925
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a test, I compiled GHC 7.10.2 from source using `make -j12` on the Samsung 840 EVO (latest (EXT0DB6Q) firmware), on 3 different versions of Ubuntu: 14.04, 15.04, and 15.10.  I didn't add any kernel command-line options or otherwise try to manually disable NCQ or TRIM support.

GHC built successfully on 14.04 and 15.04 with no SATA/NCQ issues. It's in the process of building on 15.10 as I write this, but I don't feel like more evidence is needed at this point. The system also handled the 14.04 install and 2 full distro upgrades (14.04 -> 15.04, 15.04 -> 15.10) perfectly. I'm now convinced this is not a hardware issue. In NixOS 15.09 with the same hardware, I get NCQ errors as soon as I do anything as simple as editing a file.

Here are the results of `dmesg | grep -i ncq` on the two most recent Ubuntu versions:

Ubuntu 15.04 (linux-image-generic 3.19.0.37.36):

```
[    2.347661] ahci 0000:00:1f.2: flags: 64bit ncq sntf pm led clo pio slum part ems apst 
[    2.707964] ata2.00: 488397168 sectors, multi 1: LBA48 NCQ (depth 31/32), AA
```

Ubuntu 15.10 (linux-image-generic 4.2.0.19.21):

```
[    2.459704] ahci 0000:00:1f.2: flags: 64bit ncq sntf pm led clo pio slum part ems apst 
[    2.820158] ata2.00: 488397168 sectors, multi 1: LBA48 NCQ (depth 31/32), AA
```

No mention of "horkage" in any logs or in `dmesg`.

I will probably set the SATA mode to IDE in BIOS and use NixOS that way until this is resolved.

I don't suppose there's any easy way to use a Debian/Ubuntu kernel with NixOS, is there? I Googled a bit but came up empty.
