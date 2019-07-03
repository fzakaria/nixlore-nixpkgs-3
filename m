From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 03 Jul 2019 19:57:54 +0000
Message-ID: <63720.c508234486@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-508234486
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appear to be some blocking issues on the current kernel when built for aarch64 which I would argue block merging it into NixOS.

Some of these are tracked in the following issue: https://github.com/raspberrypi/linux/issues/3032 

From what I can ascertain, at the time of writing this comment:

* there seems to be a problem addressing more than 1GB of memory when root is on the SD card, the workaround is to chainload from SD onto a USB drive
* the current tagged version of the kernel (20190620-1) does not compile properly due to a problem with the BCM2835 video driver; this has been fixed in [this issue](https://github.com/raspberrypi/linux/issues/3031) by disabling it altogether, which is far from ideal (but hey, at least it boots and gets to X)

Someone has succeeded in getting Gentoo to boot with an aarch64 kernel, written up [here](https://www.raspberrypi.org/forums/viewtopic.php?p=1491136#p1491136) - but that memory problem feels like a bit of a blocker. Keeping an eye on that issue to see if there's a resolution.

I guess once that's fixed, we could target a specific commit of the kernel instead of the 20190620-1 release - though I'm not sure merging that kind of potential instability is a good idea. Open to comment.
