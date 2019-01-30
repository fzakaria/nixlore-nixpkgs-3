From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 30 Jan 2019 05:40:39 +0000
Message-ID: <42838.c458818995@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-458818995
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 what kind of error do you have ? I have
```
make: Entering directory '/build/source'
make[1]: Entering directory '/build/source/build'
  HOSTCC  scripts/basic/fixdep
  GEN     ./Makefile
  HOSTCC  scripts/kconfig/conf.o
  SHIPPED scripts/kconfig/zconf.tab.c
  SHIPPED scripts/kconfig/zconf.lex.c
  HOSTCC  scripts/kconfig/zconf.tab.o
  HOSTLD  scripts/kconfig/conf
***
*** Can't find default configuration "arch/x86/configs/odroidxu4_defconfig"!
***

```
which shouldn't be influenceed by my changes. Also I can reproduce this error on nixos-unstable so it must be some other change
nix build -f channel:nixos-unstable linux_hardkernel_4_14
