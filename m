From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Wed, 21 Nov 2018 07:10:24 +0000
Message-ID: <50562.c440560586@nixpkgs.nixlore.dev>
In-Reply-To: <50562@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#issuecomment-440560586
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, feel to do whatever is right, then. I'm not possessive of the code.

Note however, that

>> The problem is that AFAIK you have to set the host platform to i386-pc-elf for coreboot to cross-compile.
>
>We can lie to coreboot or patch it.

you will have to patch a lot of things then, "*-pc-*" is used not just by coreboot but almost all the bare-hardware things, and it is the standard thing for `config.sub` script. Which you can easily see for yourself. Do
```
$ ls /nix/store/*-source/config.sub
```
and read through several of those files.

Running any one of them with the subject arch gives it back
```
$ /nix/store/<something>/config.sub "i386-pc-elf"
i386-pc-elf
```
which means that "i386-pc-elf" is a canonical value, i.e. it doesn't reduce to anything else (i.e. you can't just stick "unknown" there, "unknown" is a different canonical value).

`config.sub` parses things into `basic_machine` and `os` (and "i386-pc" is the "basic_machine" here) so, in some sense, the actual problem with supporting that in nixpkgs is that the lib tries to parse out more structure (like `kernel`) than there is.

Note that I'm not saying that reimplementing `config.sub` in nix would be a good idea (it's probably not, there's a bunch of outdated stuff there we will probably never support), I'm just saying that supporting canonical values `config.sub` produces is, as that will significantly reduce (if not eliminate) required patching.

E.g. by applying the patch in question I want able to build coreboot without any changes.
