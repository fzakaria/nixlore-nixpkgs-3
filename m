From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Mon, 19 Nov 2018 01:30:08 +0000
Message-ID: <50562.c439746020@nixpkgs.nixlore.dev>
In-Reply-To: <50562@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#issuecomment-439746020
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> coreboot needs no libc, it's a BIOS.

There exists many pure functions in libc, which newlib provides.

> Is that the case currently @Ericson2314

It didn't look like it. TBH this is part of the reason why I hop we can get away with the newlib case. it should be basically free at runtime when not used (since static linking).

> The problem is that AFAIK you have to set the host platform to i386-pc-elf for coreboot to cross-compile. 

We can lie to coreboot or patch it.

> SGTM. Should I add those in this PR?

Please do, and also remove `isi386` and make `isi686 = isx86_32`. Maybe even add `i486`, `i586`, etc, so people get the point that the granularity is over the top.

> AFAIK i386 in this instance is a 133tspeak for "real mode". I.e. the most basic set of opcodes that all x86 CPUs should be able to run just after the reset.

I doubt its anything that specific. I bios would get a trip though the whole 1980s in different modes. I think this is just some arbitrary historical choice on coreboot's part.
