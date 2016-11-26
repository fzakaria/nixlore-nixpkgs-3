From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 23:25:01 +0000
Message-ID: <15043.rc89679891@nixpkgs.nixlore.dev>
In-Reply-To: <15043.rc89674043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.rc89674043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89679891
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
> @@ -1,4 +1,9 @@
> -{ system, allPackages ? import ../../.., config }:
> +{ _defaults    ? import ../debug.nix
> +, argsResolved ? _defaults.extend (_: _: args)
> +, allPackages  ? argsResolved.allPackages

I agree in principle, but here are two headaches:

1. One of the nixpkgs tests is building darwin bootstrap tools and booting a stdenv with it, so I need a decent portion of this complexity just to make an `allPackages` argument suitable for that test to pass.

2. I beleive the goal wrt debugging is less tracing than being able to load a small subset up, potentially with different arguments. That's also why these files are big `rec { .. }` rather than `let .. in ..`.

@copumpkin I think you are the person to ask via both of these, and more broadly what to do with this final commit.
