From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] really check requiredKernelConfig
Date: Wed, 18 Sep 2019 12:58:55 +0000
Message-ID: <69013.c532672479@nixpkgs.nixlore.dev>
In-Reply-To: <69013@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013#issuecomment-532672479
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at first, I had moved the check to a check-config.pl but I was not sure how to integrate with nixos/modules/system/boot/kernel.nix (I believe it's an IFD situation ? frowned upon) so I translated it to nix.
Maybe we could disable these checks by default ? nixpkgs currently runs the check only for linuxManualConfig  I believe because of:
`assertions = if config.boot.kernelPackages.kernel ? features then []`
so that wouldn't change much.
