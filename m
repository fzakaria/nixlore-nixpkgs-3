From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types, nixos/autorandr: fix merging of matrixOf types
Date: Tue, 29 Dec 2026 15:51:57 +0000
Message-ID: <589721.rc5087891727@nixpkgs.nixlore.dev>
In-Reply-To: <589721.rc5085333809@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev> <589721.rc5085333809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721#discussion_r5087891727
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -98,18 +98,24 @@ let
> [...]
>        binOp =
>          a: b:
>          let
>            merged = a.elemType.typeMerge b.elemType.functor;
>          in
> -        if merged == null then null else { elemType = merged; };
> +        # This helper cannot merge parameters other than elemType, so it requires them to be equal.
> +        if removeAttrs a [ "elemType" ] != removeAttrs b [ "elemType" ] || merged == null then

I've restored `binOp` to its previous shape. `matrixOf` now overrides it and compares n and m itself.
