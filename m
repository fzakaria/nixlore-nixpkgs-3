From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic/switch_root issue
Date: Sun, 07 Jan 2018 17:01:43 +0000
Message-ID: <26585.c355836511@nixpkgs.nixlore.dev>
In-Reply-To: <26585@nixpkgs.nixlore.dev>
References: <26585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26585#issuecomment-355836511
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you don't have this issue anymore, but do you still know, what

- kernel version
- filesystem
- raid/lvm/encryption

you used? Had a similar issue now, after giving the system time to start the devices (see my comment on https://github.com/NixOS/nixpkgs/issues/32588) and got it fixed, by replacing `boot.initrd.availableKernelModules` with `boot.initrd.kernelModules`
