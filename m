From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 11 Nov 2017 07:39:27 +0000
Message-ID: <31150.rc150377388@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150202765@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150202765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150377388
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchurl, unzip }:
> +
> +{ crateName
> +, version
> +, sha256
> +, ... } @ args:
> +
> +lib.overrideDerivation (fetchurl ({

Ok, the current code works, and the call to `overrideAttrs` would be slightly different I guess (and I'd have to guess how to use it by looking at its source code, because I can't find its documentation).

If `fetchzip` starts using `overrideAttrs`, I'll happily follow.
