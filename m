From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types, nixos/autorandr: fix merging of matrixOf types
Date: Tue, 29 Dec 2026 11:43:05 +0000
Message-ID: <589721.rc5085333809@nixpkgs.nixlore.dev>
In-Reply-To: <589721.patch.ff1e00bbf350@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev> <589721.patch.ff1e00bbf350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721#discussion_r5085333809
X-GitHub-Login: hsjobeki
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

I am afraid that this might be a silent place for pointer equality of functions.
