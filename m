From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simutrans: 120.2.2 -> 120.4.1
Date: Sat, 21 Mar 2020 09:24:48 +0000
Message-ID: <83022.c602018424@nixpkgs.nixlore.dev>
In-Reply-To: <83022@nixpkgs.nixlore.dev>
References: <83022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83022#issuecomment-602018424
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__nix-info -m:__
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.03beta687.16dd1df0817 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(pschuprikov): `""`
 - channels(root): `"nixos-20.03beta687.16dd1df0817, nixos-stable-19.09.2284.bf7c0f0461e, nixos-unstable-20.09pre217537.d96bd3394b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

__simutrans -debug 5__ doesn't get much more talkative:

```
Use work dir /nix/store/1vic2mmap93ahpmq5h957ddi3abwjmi1-simutrans-120.4.1/bin/
Reading low level config data ...
Simutrans version 120.4.1 from Sep 23 2018
SDL_driver=x11, hw_available=0, video_mem=0, blit_sw=0, bpp=32, bytes=4
Screen Flags: requested=10, actual=10
dr_os_open(SDL): SDL realized screen size width=704, height=560 (requested w=704, h=560)
Error: Cannot open 'font/prop.fnt'
Error: Cannot open 'font/prop.fnt'
No fonts found!Error: No fonts found!
```

Running __simutrans__ from `/nix/store/1vic2mmap93ahpmq5h957ddi3abwjmi1-simutrans-120.4.1/share/simutrans` with the `-use_workdir` does _not_ give that error.
