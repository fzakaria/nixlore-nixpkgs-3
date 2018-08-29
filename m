From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Wed, 29 Aug 2018 14:51:10 +0000
Message-ID: <33686.c416982619@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-416982619
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the error message I found:

```
isohybrid: Warning: more than 1024 cylinders: 1102
isohybrid: Not all BIOSes will be able to boot this device
```

this is already true in 18.09's build of the install image:
> ISO image produced: 556512 sectors
> Written to medium : 556512 sectors at LBA 0
> Writing to 'stdio:/nix/store/30r53g56g0gh9cpcgdv90hqqga8rgf7h-nixos-graphical-18.09pre150780.a823fb3ae5e-x86_64-linux.iso/iso/nixos-graphical-18.09pre150780.a823fb3ae5e-x86_64-linux.iso' completed successfully.
> 
> Making image hybrid...
> isohybrid: Warning: more than 1024 cylinders: 1087
> isohybrid: Not all BIOSes will be able to boot this device

 -- https://nix-cache.s3.amazonaws.com/log/vcmba1p8gyfw49hc5p547ln25mc4xmfg-nixos-graphical-18.09pre150780.a823fb3ae5e-x86_64-linux.iso.drv

however it is not in the 18.03 image build:

> ISO image produced: 518656 sectors
> Written to medium : 518656 sectors at LBA 0
> Writing to 'stdio:/nix/store/yc5i1bdbsqpw7h14b041d75j900yrr01-nixos-graphical-18.03.133173.561866ab17b-x86_64-linux.iso/iso/nixos-graphical-18.03.133173.561866ab17b-x86_64-linux.iso' completed successfully.
> 
> Making image hybrid...

-- https://nix-cache.s3.amazonaws.com/log/076wkccbarikn6ndbpxs867p688v0x57-nixos-graphical-18.03.133173.561866ab17b-x86_64-linux.iso.drv

We may want to see why we increased by 3k sectors and try to keep it small. However, to find out if this was a blocker,  I did some research in to what this vague warning actually means.

Thanks to rcf in ##linux on Freenode, I learned this is going to be a non-issue for any system newer than MSDOS basically:

> Yes, this is about booting the hybrid ISO on an old BIOS.  Unfortunately
> some idiot BIOS vendors decided that USB sticks didn't need EDD support.

-- https://www.syslinux.org/archives/2015-March/023306.html

and for more information: https://en.wikipedia.org/wiki/INT_13H#EDD

However, rcf noted some boot firmware vendors suck and still don't support EDD for USB disks. This means if a user has a problem with booting the graphical disk, they should try the non-graphical disk.

---

Overall, I would be honored to press the merge button.
