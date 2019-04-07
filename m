From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundlerEnv: improve handling of groups
Date: Sun, 07 Apr 2019 21:36:58 +0000
Message-ID: <51884.rc272853113@nixpkgs.nixlore.dev>
In-Reply-To: <51884.patch.67b1265fb3d3@nixpkgs.nixlore.dev>
References: <51884@nixpkgs.nixlore.dev> <51884.patch.67b1265fb3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51884#discussion_r272853113
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -24,6 +24,16 @@ rec {
> [...]
>  
> +  # Return the fixpoint that `f` converges to when called recursively, starting
> +  # with the input `x`.
> +  #
> +  #     nix-repl> converge (x: x / 2) 16
> +  #     0
> +  converge = f: x:
> +    if (f x) == x

@alyssais 
This could be optimized by introducing a let binding, i.e.

```
converge = f: x:
  let f_of_x = f x;
  in if f_of_x == x
    then x
    else converge f f_of_x;
```

That way `f x` doesn't have to be evaluated twice.
