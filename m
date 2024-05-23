From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS stage-1 xen modprobe errors
Date: Thu, 23 May 2024 07:45:30 +0000
Message-ID: <46881.c2126446133@nixpkgs.nixlore.dev>
In-Reply-To: <46881@nixpkgs.nixlore.dev>
References: <46881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46881#issuecomment-2126446133
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module loads fine on `aarch64` but fails to load on `x64_64`. odd

First of all. `xen-blkfront` has a proper alias set up; so it should be automatically loaded by udev anyway. no need for us to explicitly load it

```
filename:       /run/booted-system/kernel-modules/lib/modules/6.6.31/kernel/drivers/block/xen-blkfront.ko.xz
alias:          xenblk
alias:          xen:vbd
alias:          block-major-202-*
license:        GPL
description:    Xen virtual block device frontend
depends:
retpoline:      Y
intree:         Y
name:           xen_blkfront
vermagic:       6.6.31 SMP preempt mod_unload
parm:           max_indirect_segments:Maximum amount of segments in indirect requests (default is 32) (uint)
parm:           max_queues:Maximum number of hardware queues/rings used per virtual disk (uint)
parm:           max_ring_page_order:Maximum order of pages to be used for the shared ring (int)
parm:           trusted:Is the backend trusted (bool)
parm:           feature_persistent:Enables the persistent grants feature (bool)
```
