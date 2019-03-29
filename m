From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics not working during NixOS Install
Date: Fri, 29 Mar 2019 08:24:59 +0000
Message-ID: <58275.c477911335@nixpkgs.nixlore.dev>
In-Reply-To: <58275@nixpkgs.nixlore.dev>
References: <58275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58275#issuecomment-477911335
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I understanding right that `nomodeset` made graphics output work in the installer? If so, you should probably be able to get it working in the installed system by setting `boot.kernelParams = ["nomodeset"];` in your system configuration, or one-off by editing the kernel params (works in GRUB and systemd-boot) by pressing `e` on the boot menu entry.
