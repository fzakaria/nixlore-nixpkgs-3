From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build toolchain for bare-metal arm
Date: Wed, 12 Dec 2018 18:54:03 +0000
Message-ID: <51907.c446701227@nixpkgs.nixlore.dev>
In-Reply-To: <51907@nixpkgs.nixlore.dev>
References: <51907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51907#issuecomment-446701227
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like re-adding gcc-arm-embedded is probably the easiest thing to do. [arch](https://www.archlinux.org/packages/community/x86_64/arm-none-eabi-gcc/) builds these binaries themselves so it's definitely possible to get them close enough to work. However, it's probably not all that useful, especially when ARM could change how things are configured without warning.

> I don't think pkgsCross.arm-embedded.buildPackages.gcc is a proper replacement for gcc-arm-embedded, as gcc-arm-embedded was ARM's GCC fork, which has if I remember correctly a few changes, as illustrated by this issue.

I don't think it's really a fork. They should follow GCC + binutils, upstreaming patches quickly. The main difference here is that gcc-arm-embedded is multilib while ours is single lib. We avoid providing multiple copies of libc like gcc-arm-embedded does with newlib-nano and with soft/hard floats. There are good reasons for this - each package set will have it's own configuration of GCC so as to not allow things to get mixed between the multilib.
