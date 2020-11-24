From: "jevankovich" <jevankovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Tue, 24 Nov 2020 03:25:49 +0000
Message-ID: <42242.c732625466@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-732625466
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 @tadfisher @petersjt014 I took a crack at this [here](https://github.com/jevankovich/nixpkgs/tree/f2fs-image). So far, I've only ported the aarch64 sd image, but porting the others over should be fairly straightforward.

A few notes:
- u-boot doesn't support f2fs, so /boot has to be on FAT or some other supported FS. I reverted back to /boot on FAT for simplicity but there may be better options here.
- f2fs doesn't support resizing (even expanding) a given partition once it's mounted rw (or at all?), so I had to move that into stage-1. Thankfully,  #42183 has been merged for quite a while, so I only had to add support for expanding the partition.
- The first boot will take a while, since `resize.f2fs` does quite a lot, it seems.
- Building the image in the first place takes a lot longer than the ext4 variant as well. `sload.f2fs` is not near as fast as `mkfs.ext4 -d`.

So far I've tested on a Raspberry Pi 3 B+, and it boots fine. Haven't done any extensive testing on it yet though.
