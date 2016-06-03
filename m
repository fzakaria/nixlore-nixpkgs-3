From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable OverlayFS
Date: Fri, 03 Jun 2016 21:56:38 +0000
Message-ID: <15886.c223704386@nixpkgs.nixlore.dev>
In-Reply-To: <15886@nixpkgs.nixlore.dev>
References: <15886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15886#issuecomment-223704386
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might also want to take a look at https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1478578 ([patch](https://launchpadlibrarian.net/212845522/0001-UBUNTU-SAUCE-overlayfs-Enable-user-namespace-mounts-.patch)).

See also: https://lists.debian.org/debian-kernel/2015/09/msg00000.html

> The kernel has renamed overlayfs to overlay:
> 
> https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=ef94b1864d1ed5be54376404bb23d22ed0481feb
> 
> However, it expected distributions to keep the old name around, because userspace software might rely on it.

Looks like we'd need to use a newer patch than https://github.com/NixOS/nixpkgs/commit/84c0098117e329ef370153a1ecaa19ee72f336b5 for Linux >= 4.0.
