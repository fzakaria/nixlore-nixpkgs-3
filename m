From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Tue, 26 Nov 2019 03:10:44 +0000
Message-ID: <74174.c558439222@nixpkgs.nixlore.dev>
In-Reply-To: <74174@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#issuecomment-558439222
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the Syslinux documentation (wiki)

> Alternatively, the ISO 9660 production program **"xorriso" can enhance its results by isohybrid, if an MBR template file from the local Syslinux installation is provided**. The names of these files match the "isohdp[fp]x*.bin" pattern and are to be found in Syslinux under the "./[bios/]mbr" directory or installed as, for example, "/usr/lib/syslinux/isohdpfx.bin".   
> [...]  
> The resulting ISO image needs no further treatment by isohybrid tools. 
— https://wiki.syslinux.org/wiki/index.php?title=Isohybrid

It looks like the `isohybrid` from Syslinux can be removed entirely, as long as `xorriso` is given the appropriate files to embed.

There is also a section about UEFI documenting the proper invocation for `xorriso`.
