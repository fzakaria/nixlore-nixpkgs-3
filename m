From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Do not check for duplicated devices in mirroredBoots on UEFI
Date: Sat, 17 Sep 2016 02:25:23 +0000
Message-ID: <18625.c247743945@nixpkgs.nixlore.dev>
In-Reply-To: <18625@nixpkgs.nixlore.dev>
References: <18625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247743945
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this automatically clone the ESP partitions somehow, or is that still expected to be done outside of NixOS? I have a script that currently does this based on checksums (to avoid continuous cloning). Also if automatic cloning is supported, (essentially we're hacking our own RAID for ESP) then this should be extended to bootloader neutral configuration, so that it can work for gummiboot as well?

Maybe an option like `boot.loader.efi.cloning = true;`?
