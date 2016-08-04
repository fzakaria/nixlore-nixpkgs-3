From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't Boot LiveCD ISO from USB
Date: Thu, 04 Aug 2016 21:57:46 +0000
Message-ID: <17496.c237696202@nixpkgs.nixlore.dev>
In-Reply-To: <17496@nixpkgs.nixlore.dev>
References: <17496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17496#issuecomment-237696202
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you see device nodes for the hdd in /dev?
what does `cat /proc/cmdline` show?

`/dev/sdc1: DOS/MBR boot sector, code offset 0x58+2, OEM-ID "SYSLINUX", sectors/cluster 32, Media descriptor 0xf8, sectors/track 32, heads 255, hidden sectors 2, sectors 62844670 (volumes > 32 MB) , FAT (32 bit), sectors/FAT 15336, serial number 0xf5ca18e8, label: "NIXOS_ISO  "`

is that 2 extra spaces in your label?, why is it fat?

the ISO file already has an MBR on it and can just boot if you dd it to a usb stick
