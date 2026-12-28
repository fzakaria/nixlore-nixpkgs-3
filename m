From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types, nixos/autorandr: fix merging of matrixOf types
Date: Mon, 28 Dec 2026 17:29:43 +0000
Message-ID: <589721.rc5076818367@nixpkgs.nixlore.dev>
In-Reply-To: <589721.rc5076186774@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev> <589721.rc5076186774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721#discussion_r5076818367
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228172943.eCcZZBPKWVPL3ESVrbNA3LZACvFU8-BK6l0X-2LTaGA@z>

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

Fair. I’ve reworked the comment to make it clear that this is a limitation of the helper, not of the parameters themselves. If you've got a specific phrasing in mind I'll happily adopt your suggestion as-is, if provided. :)
