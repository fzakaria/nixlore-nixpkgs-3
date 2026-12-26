From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autorandr: build matrixOf's functor from exported bindings
Date: Sat, 26 Dec 2026 09:58:34 +0000
Message-ID: <589721.rc5059947948@nixpkgs.nixlore.dev>
In-Reply-To: <589721.patch.4cb6e3fcd3ab@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev> <589721.patch.4cb6e3fcd3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721#discussion_r5059947948
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226095834.YepE58uZEgdbmvk8SopucwGD1U6AQmOJJW14sjmqUeo@z>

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

Could probably fix a bug along the way that n and m are equal.
`if a.n != b.n || a.m != b.m then null else ...`

unfortunately `null` is the only way to return a type merge error right now.
