From: "dasjoe" <dasjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix ZFS root mount
Date: Fri, 18 Sep 2015 22:15:40 +0000
Message-ID: <9905.c141581898@nixpkgs.nixlore.dev>
In-Reply-To: <9905@nixpkgs.nixlore.dev>
References: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905#issuecomment-141581898
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in #9904, a non-working /etc/fstab line gets built for setups that boot off datasets with explicit or inherited non-legacy mountpoints, leading to a system that gets stuck during stage-1.
When not using `mountpoint=legacy` you need to mount the required datasets using the (undocumented) `zfsutil` flag:  `mount -t zfs -o zfsutil pool/root-dataset /mnt-root/`, otherwise the mount will fail.

Also, if `mount -t zfs pool/root-dataset /mnt-root/` would work, it would set `pool/root-dataset`'s mountpoint property to /mnt-root/, causing all descendant datasets to inherit a wrong mountpoint.
