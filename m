From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Sat, 12 Mar 2016 10:24:36 +0000
Message-ID: <13559.c195710634@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-195710634
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a fix https://github.com/NixOS/nixpkgs/commit/dbcb9010360aa421fddbeee14d6de8d1aef187a5 to release-16.03, but now I'm getting some really weird errors on idempotent nixos-install invokations:
```
machine# Installation finished. No error reported.                                                                                                                                                                                                 [132/1924]
machine# setting up /etc...
machine# Initializing machine ID from random generator.
machine# installation finished!
machine: exit status 0
machine: must succeed: nixos-install < /dev/null >&2
machine# building the system configuration...
machine# error: anonymous function at /tmp/root/nix/store/mix539jcyx47h4s0agp66zd9583m1vp2-nixos-16.03.git.58f9896/nixos/pkgs/development/libraries/polkit/default.nix:1:1 called with unexpected argument ‘spidermonkey’, at /tmp/root/nix/store/mix539jcyx4
7h4s0agp66zd9583m1vp2-nixos-16.03.git.58f9896/nixos/lib/customisation.nix:56:12
machine# (use ‘--show-trace’ to show detailed location information)
```
Happens a;so on 16.03 channel commit (that passed tests), so I'm really confused.
