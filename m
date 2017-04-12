From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Wed, 12 Apr 2017 19:55:18 +0000
Message-ID: <5829.c293689337@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-293689337
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently experiencing this issue on several machines, all Mac hardware.  
I've tried `dd`'ing to several different disks, and also attempted the syslinux method documented [here](https://nixos.org/wiki/Installing_NixOS_from_a_USB_stick).  

Each attempt results in the same issue: I get the bootloader, but upon attempting to boot either the standard config, or nomodeset, or any of the debug kernel options, it instantly goes to a black screen.  

One thing I've noticed is that the LED indicator on the USB devices I have tried that indicates I/O glows solid as soon as I select a menu entry, which would imply no data is attempting to be read from the disk. That said... I'm not sure how useful that information is. I figure it could imply a kernel failure, rather than simply a graphical failure.  

Wondering how I can debug this further. I've spoken with someone on the #nixos IRC channel who's successfully booted and installed NixOS on the exact same MacBook Air model I've been attempting this on (also observed this issue on other systems, too).  

Thanks in advance for any advice on this.

EDIT: I should also mention I'm trying this with the current release of NixOS (17.03), but the same behaviour is observed with all previous install media still available (15/16,etc.)
