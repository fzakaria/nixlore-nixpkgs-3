From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Random test failures in nixos.tests.boot.biosUsb
Date: Wed, 10 Feb 2021 17:57:59 +0000
Message-ID: <15690.c776899265@nixpkgs.nixlore.dev>
In-Reply-To: <15690@nixpkgs.nixlore.dev>
References: <15690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15690#issuecomment-776899265
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you familiar with syslinux?

Not really. Only a bit as a user when I initially worked on USB boot support of NixOS.

That said, I did do a bit of spelunking in the syslinux code and did find that it tries to do this a number of times (retry count):

https://github.com/geneC/syslinux/blob/5e426532210bb830d2d7426eb8d8c154d9dfcba6/com32/lib/syslinux/disk.c#L52

There is does call interrupt 13, which is used to read from disks.

The error that @edolstra mentioned in the description is elsewhere:

https://github.com/geneC/syslinux/blob/5e426532210bb830d2d7426eb8d8c154d9dfcba6/core/fs/diskio_bios.c#L139-L142

It seems that error is also triggered when interrupt 13 is tried too many times. It has its own int13 call, so it also handles its own retry-count. The retry-count of this function is here:

https://github.com/geneC/syslinux/blob/5e426532210bb830d2d7426eb8d8c154d9dfcba6/core/fs/diskio_bios.c#L6

There doesn't seem to be a way to change this using configuration, so we would have to patch the code to increase the timeout.

This is all because interrupt 13 (IO) on the build server inside qemu is failing 6 times... or so it seems from what I'm reading in the syslinux code. I'm not sure we should be fixing syslinux, as there might be many other low-level tests that might be failing this way. Maybe there is some configuration within qemu to increase disk timeout?
