From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types, nixos/autorandr: fix merging of matrixOf types
Date: Mon, 28 Dec 2026 16:27:09 +0000
Message-ID: <589721.rc5076186774@nixpkgs.nixlore.dev>
In-Reply-To: <589721.patch.2b98628a9f55@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev> <589721.patch.2b98628a9f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721#discussion_r5076186774
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228162709.pvvSOxOHxaqeKS3AdxALbYf4-TxTeXiOlC33sTDTISM@z>

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -98,18 +98,24 @@ let
> [...]
> +      inherit name type payload;
>        binOp =
>          a: b:
>          let
>            merged = a.elemType.typeMerge b.elemType.functor;
>          in
> -        if merged == null then null else { elemType = merged; };
> +        # Parameters other than elemType have no merge operation, so they must agree.

overclaiming a bit here. They may well have a valid merge operation, but this function doesn't have a way of knowing it, as of yet.
