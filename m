From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics not working during NixOS Install
Date: Tue, 26 Mar 2019 23:50:07 +0000
Message-ID: <58275.c476899587@nixpkgs.nixlore.dev>
In-Reply-To: <58275@nixpkgs.nixlore.dev>
References: <58275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58275#issuecomment-476899587
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the solution is to modify Nix's kernel config to support more graphics hardware.

Do you know which kernel configuration options might be missing? Could you add the output of `uname -a` from that Ubuntu install, and the output of `zcat /proc/config.gz`? This would help identifying which kernel options are different. Additionally, the output of `dmesg` from both the working Ubuntu, and non-working NixOS could help, if the kernel is noisy enough about the features.

Since the *P7H55-M LE* motherboard is for ~2010-era CPUs, this shouldn't be an issue of the kernel being too old for the hardware.
