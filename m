From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_3_10: 3.10.96 -> 3.10.97
Date: Wed, 24 Feb 2016 17:13:04 +0000
Message-ID: <13405.c188357637@nixpkgs.nixlore.dev>
In-Reply-To: <13405@nixpkgs.nixlore.dev>
References: <13405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13405#issuecomment-188357637
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem but have absolutely no idea how to fix it:

```
GOT: Prompt: PCI Express Hotplug driver
GOT:   Location:
GOT:     -> Bus options (PCI etc.)
GOT:       -> PCI support (PCI [=y])
GOT:         -> PCI Express support (PCIEPORTBUS [=y])
GOT:   Defined at drivers/pci/pcie/Kconfig:16
GOT:   Depends on: HOTPLUG_PCI [=m] && PCIEPORTBUS [=y]
GOT: 
GOT: 
GOT: 
QUESTION:     PCI Express Hotplug driver, NAME: HOTPLUG_PCI_PCIE, ALTS: M/n/?, ANSWER: y
repeated question:     PCI Express Hotplug driver at /nix/store/xzqksq6iiwd213x77zik4pw3smahn85g-generate-config.pl line 80.

Error in reading or end of file.

Error in reading or end of file.

Error in reading or end of file.
```

We answer "y" but that is not a valid answer to the question. It seems that this will then cause the issue.
Props actually go to this 2011 nix-dev thread:
http://lists.science.uu.nl/pipermail/nix-dev/2011-August/006519.html
