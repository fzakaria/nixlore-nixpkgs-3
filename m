From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 17:58:10 +0000
Message-ID: <7869.c102827648@nixpkgs.nixlore.dev>
In-Reply-To: <7869@nixpkgs.nixlore.dev>
References: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869#issuecomment-102827648
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the [mingetty service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/ttys/agetty.nix) and it seems that there is not an attribute called `ttys`, so I tried removing just that line from [nova-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/nova-image.nix#L109) and that resulted in a successful evaluation.
