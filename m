From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland
Date: Fri, 01 May 2020 21:13:05 +0000
Message-ID: <43757.c622570682@nixpkgs.nixlore.dev>
In-Reply-To: <43757@nixpkgs.nixlore.dev>
References: <43757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-622570682
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the problem is that normal Plasma Wayland startup routines (ones that run when `startplasma-wayland` is launched) fail because constructed environment becomes too large for kinit to handle, even with https://github.com/NixOS/nixpkgs/commit/c75860918f0e470bcc881414bd039d7c6c541a21 :
`/nix/store/6i37rkjvalxd903gmkd63bzp5bgddsyb-kinit-5.66.0/libexec/kf5/start_kdeinit: exceeded environment length limit`
`/nix/store/6i37rkjvalxd903gmkd63bzp5bgddsyb-kinit-5.66.0/libexec/kf5/start_kdeinit_wrapper" ("--kded", "+kcminit_startup") exited with code 1`

I have submitted proposal to change Qt plugin paths handling in nixpkgs, https://github.com/NixOS/nixpkgs/issues/86369 ; I think it will eradicate the need for these wrappers which build enormous env vars.
