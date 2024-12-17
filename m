From: "ericswpark" <ericswpark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when printing to canon printer
Date: Tue, 17 Dec 2024 05:15:14 +0000
Message-ID: <44330.c2547525757@nixpkgs.nixlore.dev>
In-Reply-To: <44330@nixpkgs.nixlore.dev>
References: <44330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44330#issuecomment-2547525757
X-GitHub-Login: ericswpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to dig up an old issue but it appears to still be relevant. Just tried setting up a MF624Cw printer on my NixOS unstable installation and while adding the printer works (through KDE printer settings or CUPS page), trying to print results in an error. Sometimes it's the same as the OP, sometimes I get the following:

```
src = bidiCommon.c, line = 1262, err = 0¥nI/O warning : failed to load "/usr/share/cnpkbidir/cnpkbidir_info_001.xml": No such file or directory
```

I am not sure but maybe the driver is still looking for FHS paths as per #79689?

Am happy to test any patches while I have access to this printer.

Edit: the printer requires the ufs2 driver on other platforms. I will post the configuration I used later today.

Edit2: here is the configuration I used: https://github.com/ericswpark/nixos-config/blob/master/hosts/common/hw/printers.nix
