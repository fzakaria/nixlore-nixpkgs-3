From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS unstable fails to build with latest Kernel
Date: Wed, 17 Apr 2019 12:42:18 +0000
Message-ID: <59770.c484065986@nixpkgs.nixlore.dev>
In-Reply-To: <59770@nixpkgs.nixlore.dev>
References: <59770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59770#issuecomment-484065986
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because [zfs-0.8.0-rc3 doesn't support Linux 5](https://github.com/zfsonlinux/zfs/releases/tag/zfs-0.8.0-rc3):

> Supported Kernels
>    Compatible with 2.6.32 - 4.20 Linux kernels.

If you need Linux 5 but not zfs 0.8, you can switch back to zfs 0.7, which supports Linux 5 (rc3, don't know about .0.7).

If you need zfs 0.8-rc3, but don't require Linux 5, just use the default kernelPackages.
