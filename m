From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Sun, 15 Nov 2015 16:10:41 +0000
Message-ID: <11003.c156824640@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-156824640
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of this happens during stage 1, and AFAICS systemd does not yet run then. The stage 1 shell script could simply wait in a loop until the pool containing the root FS became available. A ten second timeout wouldn't hurt, either. The latter seems to be what other distributions do when `mount` cannot proceed.

In an ideal world, one could wait for the relevant block device's device driver module to signal when it has completely finished probing. It may even be possible for NVMe, but I suspect that it's not possible to do that in the general case because from `udev`'s point of view devices can pop up and vanish all the time, making the notion of "finishing all processing" meaningless.

Another thought. If mounting the root (Z)FS was managed through ZFS (`zfs set mountpoint=/ ${SOMEZFS}`), as opposed to what is done currently with `legacy` mountpoints, one could probably simply wait for `/mnt-root`'s mount to pop into existence, as ZFS does its own event processing.

**EDIT** But I suspect this may not be as easy since the mountpoint shifts between stages (`/mnt-root` vs. `/`).

**EDIT** I also found two interesting NixOS tidbits surrounding the core issue of slowly initialized root FS block devices:
- http://yellowgrass.org/issue/NixOS/48 recognized this problem nearly nine years ago. This is a sufficient amount of time for me to not be entirely confident in its suggested workaround: using `exec /init` to simply restart stage 1 from the beginning. No idea whether that's still safe.
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L368 includes provisions for non-"pseudo-devices" to be waited for before mounting. That's a bit late for `zpool import` but there is an opportunity for reuse and/or refactoring.
