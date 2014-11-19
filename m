From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 19 Nov 2014 22:35:13 +0000
Message-ID: <4678.c63727359@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-63727359
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the issue that made unetbootin not work with the syslinux-based ISO. The fix was rather easy (split the kernel from the kernel commandline into an `APPEND` line), but figuring this out turned out to be hard.

Apart from that, I've added a few tests to check whether the ISO boots with:
- Legacy bios + CD-rom
- Legacy bios + USB
- UEFI + CD-rom
- UEFI + USB

I haven't been able to create a test for Unetbootin yet... I'm not sure how to do this, since (I think) it needs the following steps:
- Build the ISO.
- Create an empty image file.
- Boot an emulator that has the image file as a writable USB device and mount the USB device.
- Run Unetbootin inside the emulator to burn the ISO to the USB device.
- Run a new emulator that has the image file as read-only USB device and see whether it reaches `multi-user.target`.

It might be possible to call Unetbootin directly and have it 'burn' the image file without emulator, but then you would need to mount the image file, which usually requires root. Your thoughts on this would be good for me to know.

Somehow Github doesn't update this pull request anymore with the new commits (because it's closed?), but the progress can be found here: https://github.com/bobvanderlinden/nixpkgs/compare/feature-syslinuxiso
If I need to create a new PR, let me know.
