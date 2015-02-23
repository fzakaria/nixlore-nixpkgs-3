From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 23 Feb 2015 22:35:48 +0000
Message-ID: <4678.c75652779@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-75652779
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased my code onto the latest upstream/master. This is what I found:
- All Qemu boot unit-tests work: UEFI, legacy, USB, CD.
- Legacy booting worked on my PC (Gigabyte) and laptop (Lenovo).
- UEFI was not recognized on my PC (Gigabyte) and also laptop (Lenovo). That means, the bios doesn't even see the disk as an UEFI one, couldn't get it starting to boot on both systems.

This is quite strange. It's different from what I experienced with @lethalman's image and different from before.

@lethalman ~~yes, i'm also afraid something non-deterministic is going on.~~ (not sure anymore) Does that also explain why every time an ISO is generated, it creates a different hash? Is there a way to make sure it always creates exactly the same?

@edolstra Yes! That would be very helpful. Having a single source for the ISOs and a single machine building them so that we all have a single test-case would help a lot!

EDIT: I've put the previous version (that should still work when I build it) here: https://github.com/bobvanderlinden/nixpkgs/tree/feature-syslinuxiso-20150203
