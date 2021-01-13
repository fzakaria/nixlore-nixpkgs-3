From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Do not allow missing kernel modules in initrd
Date: Wed, 13 Jan 2021 09:58:06 +0000
Message-ID: <78430.c759339550@nixpkgs.nixlore.dev>
In-Reply-To: <78430@nixpkgs.nixlore.dev>
References: <78430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-759339550
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit also broke our [aarch64 ISO build](https://hydra.nixos.org/build/134992689) and thus is blocking `nixos-unstable` channel.
> 
> > modprobe: FATAL: Module vmw_balloon not found in directory /nix/store/jz2zc29g4lw24jhcb452ph2ji4jp70mj-linux-5.4.88-modules/lib/modules/5.4.88

I can't find any reference of `vmw_balloon` in nixpkgs, yet its listed as a *root* module in the logs. Does the builder have `vmw_balloon` in its kernel cmdline by any chance?
