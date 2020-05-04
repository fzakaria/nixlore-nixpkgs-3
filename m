From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quartus requires i686-linux to build on x86_64-linux
Date: Mon, 04 May 2020 12:25:27 +0000
Message-ID: <86506.c623432949@nixpkgs.nixlore.dev>
In-Reply-To: <86506@nixpkgs.nixlore.dev>
References: <86506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86506#issuecomment-623432949
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quartus does have 32-bit dependencies, and afaik these come from `nixpkgs.pkgsi686Linux`. I don't think these are avoidable, since ModelSim is a 32-bit executable. I think the strange part is that you are unable to build them. Does the below work for you?
```
> cat /run/current-system/system
x86_64-linux
> nix build -f "<nixpkgs>" pkgsi686Linux.freetype
> file result/lib/libfreetype.so.6.17.1 
result/lib/libfreetype.so.6.17.1: ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), statically linked, not stripped
```
You can add `--option builders "" --option subsituters ""` to make sure the cache is disabled.
