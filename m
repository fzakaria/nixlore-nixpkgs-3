From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 16:35:45 +0000
Message-ID: <15043.rc89674043@nixpkgs.nixlore.dev>
In-Reply-To: <15043.patch.4751d9e5ad12@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.patch.4751d9e5ad12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89674043
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
> @@ -1,4 +1,9 @@
> -{ system, allPackages ? import ../../.., config }:
> +{ _defaults    ? import ../debug.nix
> +, argsResolved ? _defaults.extend (_: _: args)
> +, allPackages  ? argsResolved.allPackages

I honestly think the code is better without these debug code.
This debug code makes it much more harder to understand what is going on with the argument.

I think if you are an stdenv developer adding a few `builtins.trace` function call is probably the easiest.
As well as making a wrapper file to invoke the right stage of the bootstrap you are looking for.
