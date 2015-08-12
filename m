From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nvidiaLegacy340 on unstable release.
Date: Wed, 12 Aug 2015 16:59:03 +0000
Message-ID: <9218.c130369879@nixpkgs.nixlore.dev>
In-Reply-To: <9218@nixpkgs.nixlore.dev>
References: <9218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9218#issuecomment-130369879
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seams like the patch is allready in place [here](https://github.com/NixOS/nixpkgs/blob/6257425dabe7ad9190d7e5d5fab3d0bc5dad366e/pkgs/os-specific/linux/nvidia-x11/nvidia-340.76-kernel-4.0.patch), but a more succesful solution seams to be in place in some [ati-drivers](https://github.com/NixOS/nixpkgs/blob/6cf49480a6a192f7f0f0ed5d5550e7fb11197f7e/pkgs/os-specific/linux/ati-drivers/kernel-api-fixes.patch) which solves the problem with macros, but it seams to be a little hacky.
``` c
#if LINUX_VERSION_CODE < KERNEL_VERSION(3,18,0)
#define __read_cr4 read_cr4
#define __write_cr4 write_cr4
#endif
```
