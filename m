From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add proper descriptions to some `settings` option types
Date: Tue, 29 Dec 2020 23:35:52 +0000
Message-ID: <88828.rc549887542@nixpkgs.nixlore.dev>
In-Reply-To: <88828.patch.fef8ffd55582@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev> <88828.patch.fef8ffd55582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828#discussion_r549887542
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -17,6 +17,18 @@ rec {
>      _type = typeName;
>    };
>  
> +  # `showsPrec d t` shows the description of type `t` in an
> +  # enclosing expression with precedence `d`. Since Nix does
> +  # not have arbitrary infix operators, only two precedences
> +  # are defined: 1 for function application, which may need
> +  # to be parenthesised, and 0 for constants.

We do have an infix operator for the types though: `either`. With this PR, `either int (either bool str)` shows as
```
signed integer or (boolean or string)
```

Which I think isn't correct, because `either` is left and right-associative, so it should be
```
signed integer or boolean or string
```

This would then also obviate the need for the `oneOf` change.

And I believe to implement this, we need a `descriptionPrec = d: ...` field on option types. This then also mirrors Haskell's `showsPrec` more closely.
