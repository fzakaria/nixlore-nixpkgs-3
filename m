From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeating bootup and shutdown errors in journald
Date: Fri, 18 Jul 2014 04:12:24 +0000
Message-ID: <3280.c49393811@nixpkgs.nixlore.dev>
In-Reply-To: <3280@nixpkgs.nixlore.dev>
References: <3280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3280#issuecomment-49393811
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast TSC error can be removed (by downgrading the status of the message) via this pending tsc.c kernel patch:
1. https://lkml.org/lkml/2012/9/26/131
2. https://lkml.org/lkml/2012/9/26/169
3. Reasoning: http://lkml.iu.edu//hypermail/linux/kernel/1209.3/00224.html

Is it possible for NixOS to apply a kernel patch in the mean time? I noticed that there's a number of patches already in NixOS -> https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/kernel

This patch would be just a small addition.

Or if NixOS cannot accept this patch in the main distribution, is there a way for me to override tsc.c for my particular NixOS instance? Basically can Nix apply kernel patches?

@edolstra
