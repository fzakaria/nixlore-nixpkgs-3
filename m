From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hfsprogs: init at 332.25
Date: Mon, 15 Feb 2016 21:30:41 +0000
Message-ID: <13017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13017
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first time I packaged something myself for integration in nixpkgs, so be alert :).

`hfsprogs` provides useful tools for dealing with HFS+ filesystems:
- `fsck.hfsplus`
- `mkfs.hfsplus`

Inspired by Arch Linux's PKGBUILD of their `hfsprogs` package: https://www.archlinux.org/packages/community/x86_64/hfsprogs/.

Before, I got this error when mounting an HFS+ partition on my MBP:

```
hfsplus: unable to find HFS+ superblock.
```

I repaired my partition by running `fsck.hfsplus -yf /dev/sda2`. Ironically, OSX's own disk repair did not help, which probably uses the same tools under the hood.

I did not test `mkfs.hfsplus`, however.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13017
base-commit: fac007ae575f222beee1f6d60298796d2daa3cf3
