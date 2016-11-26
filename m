From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 16:12:40 +0000
Message-ID: <15043.rc89673720@nixpkgs.nixlore.dev>
In-Reply-To: <15043.patch.4751d9e5ad12@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.patch.4751d9e5ad12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89673720
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
> @@ -5,7 +5,7 @@
>  }:
>  
>  rec {
> -  allPackages = import ../../..;
> +  inherit allPackages;

nit: this modification should be part of the previous commit.
