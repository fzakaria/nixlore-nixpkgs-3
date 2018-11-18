From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Sun, 18 Nov 2018 23:35:22 +0000
Message-ID: <50562.c439736413@nixpkgs.nixlore.dev>
In-Reply-To: <50562@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#issuecomment-439736413
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

> Do you actually want no libc or do you want newlib?

`coreboot` needs no `libc`, it's a BIOS.

> Oh yes, let's get rid of `pc` and just use `unknown`.

The problem is that AFAIK you _have_ to set the host platform to `i386-pc-elf` for coreboot to cross-compile. Sure, it can be parsed in nix as whatever, but the argument to the configure script must have the `pc` bit.

> So I think we should have `isx86_32` and `isx86_64`.

SGTM. Should I add those in this PR?

@matthewbauer

> I think you should add an entry to examples.nix to provide an example config for this

I have the whole of `coreboot` as an example in the patch queue somewhere but it depends on some more changes to `gcc` I can't upstream yet (not cleaned up). And I have no other examples of this.

> Perhaps this one will support some '90s CPUs while the i686 doesn't?

AFAIK i386 in this instance is a 133tspeak for "real mode". I.e. the most basic set of opcodes that all x86 CPUs should be able to run just after the reset.
