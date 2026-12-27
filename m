From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autorandr: build matrixOf's functor from exported bindings
Date: Sun, 27 Dec 2026 17:27:37 +0000
Message-ID: <589721.rc5067560550@nixpkgs.nixlore.dev>
In-Reply-To: <589721.rc5059947948@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev> <589721.rc5059947948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721#discussion_r5067560550
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
> @@ -32,14 +32,16 @@ let
> [...]
> -      );
> +      functor = lib.types.defaultFunctor name // {
> +        payload = { inherit elemType; };
> +        type = payload: matrixOf n m payload.elemType;
> +        binOp =
> +          a: b:
> +          let
> +            merged = a.elemType.typeMerge b.elemType.functor;

Gotcha, fixed. n and m are part of the functor payload now, and binOp returns null if either one differs. Declaring the same option with two different matrix sizes, say 3×3 and 2×3, fails with "already declared".

I checked mismatched rows and columns, and matching declarations still merge correctly.
