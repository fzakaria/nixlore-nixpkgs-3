From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Tue, 07 Jan 2020 16:25:44 +0000
Message-ID: <70138.rc363832135@nixpkgs.nixlore.dev>
In-Reply-To: <70138.rc363820917@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev> <70138.rc363820917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#discussion_r363832135
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -65,6 +65,10 @@ rec {
>        # definition values and locations (e.g. [ { file = "/foo.nix";
>        # value = 1; } { file = "/bar.nix"; value = 2 } ]).
>        merge ? mergeDefaultOption
> +    , # Whether this type has a value representing nothingness. If it does,
> +      # this should be a value of the form { value = <the nothing value>; }
> +      # If it doesn't, this should be {}
> +      emptyValue ? {}

Yeah this was how i wanted to implement it initially, but then things like propagation of this value would be annoying, e.g. in `unique` and `coercedTo`. This approach is also more uniform with all other parameters of `mkOptionType`.
