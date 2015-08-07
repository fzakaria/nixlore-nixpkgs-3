From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: detect when nixpkgs needs newer Nix
Date: Fri, 07 Aug 2015 08:06:02 +0000
Message-ID: <5883.c128633938@nixpkgs.nixlore.dev>
In-Reply-To: <5883@nixpkgs.nixlore.dev>
References: <5883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5883#issuecomment-128633938
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild` evaluate & realize the expression to install the latest Nix, but if it fails to evaluate then we are stuck do have some manual procedure.  Hopefully it is quite simple, but I think it would be nice to have a fallback if an expression cannot be evaluated with the current version of Nix.

I guess we don't have to make a generic solution at the moment, and can have a `<nixpkgs/pkgs/top-level/latestNix.drv>` which is used by `nixos-rebuild`.

The problem might be, how to distinguish between a failure caused by a typo, and an updated syntax.  I guess we could use `nix-build --version`.
