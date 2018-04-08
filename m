From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Sun, 08 Apr 2018 10:58:07 +0000
Message-ID: <29628.c379541058@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#issuecomment-379541058
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work on it a few weeks ago thanks to Atlassian. Recently @grahamc has picked up the work and done a really good job at stabilising things. If you'd like to test things out, please check out this branch:

https://github.com/puffnfresh/nixpkgs/commits/feature/linuxkit-builder-rebased

I also had a Nix 2.0 plugin which automatically started up the VM. It was super slick but it would randomly have problems around startup:

https://github.com/puffnfresh/linuxkit-builder

```
[ 0.732045] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
[ 0.736045] ..MP-BIOS bug: 8254 timer not connected to IO-APIC
[ 0.736045] ...trying to set up timer (IRQ0) through the 8259A ...
[ 0.736045] ..... (found apic 0 pin 2) ...
[ 0.736045] ....... failed.
[ 0.736045] ...trying to set up timer as Virtual Wire IRQ...
[ 0.744045] ..... failed.
[ 0.744045] ...trying to set up timer as ExtINT IRQ...
[ 0.752046] ..... failed :(.
[ 0.752046] Kernel panic - not syncing: IO-APIC + timer doesn't work! Boot with apic=debug and send a report. Then try booting with the 'noapic' option.
```

Only when running under nix-daemon. So that's a bit annoying. Giving up on that for now.

I'm going to get some people on my team to test out the new remote builder work and I guess we'll submit a new PR soonish.
