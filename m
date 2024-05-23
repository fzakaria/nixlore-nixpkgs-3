From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS stage-1 xen modprobe errors
Date: Thu, 23 May 2024 07:49:28 +0000
Message-ID: <46881.c2126455046@nixpkgs.nixlore.dev>
In-Reply-To: <46881@nixpkgs.nixlore.dev>
References: <46881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46881#issuecomment-2126455046
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into the linux source code,  the kernel deriver returns -ENODEV here:

https://github.com/torvalds/linux/blob/c760b3725e52403dc1b28644fb09c47a83cacea6/drivers/block/xen-blkfront.c#L2597

Which is either `true` or implemented based on `CONFIG_XEN_PVHVM`

https://github.com/torvalds/linux/blob/c760b3725e52403dc1b28644fb09c47a83cacea6/include/xen/platform_pci.h#L52

Which in turn is only implemented for x86:

https://github.com/torvalds/linux/blob/c760b3725e52403dc1b28644fb09c47a83cacea6/arch/x86/xen/platform-pci-unplug.c#L107
