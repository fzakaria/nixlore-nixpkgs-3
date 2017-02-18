From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub: add grub.useOsprober option
Date: Sat, 18 Feb 2017 21:18:22 +0000
Message-ID: <22558.c280875778@nixpkgs.nixlore.dev>
In-Reply-To: <22558@nixpkgs.nixlore.dev>
References: <22558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22558#issuecomment-280875778
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien or anybody else, I'm trying to test this, I added `useOSProber = true;` to my grub config, the output of nixos-rebuild seems like it probes for other OSes, but the resulting /boot/grub/grub.cfg is the same as without that option:

```
[florian@nausikaa:/]$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
lsblk: /dev/mapper/no*[0-9]: not a block-oriented device
lsblk: /dev/mapper/raid*[0-9]: not a block-oriented device
lsblk: /dev/mapper/disks*[0-9]: not a block-oriented device
activating the configuration...
setting up /etc...
```

I have an Arch Linux laying around on that hard disk as well. Is there a possibility to run the prober script alone to see what's its problem, or another way to debug this?
