From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel.nix: ensure same kernel is used
Date: Thu, 04 Feb 2021 00:21:48 +0000
Message-ID: <87856.c772923483@nixpkgs.nixlore.dev>
In-Reply-To: <87856@nixpkgs.nixlore.dev>
References: <87856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87856#issuecomment-772923483
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This significantly changes the semantics of the `boot.kernelPackages` option, causing all the attributes of the `linuxPackages` package set to be ignored except for the `kernel` attribute. If a user specifies a package set with customization other than to `kernel`, those extra customizations are just ignored now.

See https://github.com/NixOS/nixpkgs/pull/111845 for a fix for the original problem with `.extends`.
