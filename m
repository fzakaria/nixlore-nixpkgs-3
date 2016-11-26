From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 23:02:57 +0000
Message-ID: <15043.rc89679668@nixpkgs.nixlore.dev>
In-Reply-To: <15043.rc89673720@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.rc89673720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89679668
X-GitHub-Login: Ericson2314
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

Right. Thanks, I meant to do that and forget.
