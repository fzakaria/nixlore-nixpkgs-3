From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Tue, 14 Aug 2018 11:25:26 +0000
Message-ID: <42838.c412840058@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-412840058
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the only trouble I had left when converting the optional configurations (some dropped optional items). I was able to compile 4_4/4_9/4_18/linux_hardened.

@edolstra I left only some aliases in https://github.com/NixOS/nixpkgs/blob/826e270c8d49f8876e48583c3f70672c4d250b11/lib/kernel.nix in kernel.nix for modules/packages to configure the kernel. But they could do without it and use the full config { optional = false; tristate = "y"; } instead so I can get rid of lib/kernel.nix entirely if you insist.

My only concern now is that I changed structuredExtraConfig from being a set (current master)  to a list of set (so that lib.evalModules merges the configs). I wonder if instead one could not just pass an structuredExtraConfig=mkMerge[ {} {} ] to get the same results ?
