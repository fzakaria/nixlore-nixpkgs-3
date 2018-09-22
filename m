From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/installer: prevent race between parted and udev
Date: Sat, 22 Sep 2018 10:11:07 +0000
Message-ID: <47155.c423732558@nixpkgs.nixlore.dev>
In-Reply-To: <47155@nixpkgs.nixlore.dev>
References: <47155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47155#issuecomment-423732558
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be difficult to eliminate all causes of such races. Just looking at how they [tried to fix this in parted](http://git.savannah.gnu.org/cgit/parted.git/commit/?h=v3.2&id=0f850220b3f26bb969a1a7ff78dc550691a89566) by "sleep-and-retry" doesn't look promising.

Two things we can do to further reduce the probability of failure:

- Wrap each `parted` (and maybe also `mkfs` etc.) call with `flock /dev/vda parted ...` to acquire an exclusive lock on the device. That's what `util-linux` [recommends for `sfdisk`](https://github.com/karelzak/util-linux/blob/78686983e072bfd405c56fe18a45331dfedaeeef/disk-utils/sfdisk.8#L71). Doesn't work with `device-mapper` devices like `md` though.

-  For the swraid test which is the only one using `mdadm`, disable udev queue execution with `udevadm control --stop-exec-queue` like mentioned in the google groups thread above.
