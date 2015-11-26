From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Thu, 26 Nov 2015 19:15:59 +0000
Message-ID: <11003.c159978986@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-159978986
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's raise this blocker from the dead:

According to https://github.com/zfsonlinux/zfs/issues/2199#issuecomment-38308916, `udevadm settle` does not really wait for `uevent`s to have finished processing even though that's exactly what it says on the tin. I'm not 100% sure, but since `linux>=4.0` NVMe seems to show the same insidious behaviour USB has been exhibiting for years in that they both indicate everything's done, only to pop up device nodes seconds later. Solutions to that seem to boil down to two basic approaches:
- wait for some (configurable) amount of time that always seems to be way too long or just a little too short - pointless waiting or catastrophic failure? Take your pick;
- `zpool import` in a loop until the root filesystem appears or some reasonable timeout (e.g., 30 seconds) elapses. Waiting for one second between attempts doesn't look very objectionable.

As https://github.com/zfsonlinux/zfs/issues/330 implies, this would actually need to wait for _all_ constituent devices of a zpool to show up.

I really don't know what kernel devs think userspace is supposed to do in this case.

A variation on this problem (this time, with USB) is discussed in https://bugs.archlinux.org/task/11571. They go for the two workarounds described above. Here's where I first read that `udevadm settle` doesn't really do what one'd expect.
