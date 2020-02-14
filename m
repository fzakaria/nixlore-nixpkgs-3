From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Fri, 14 Feb 2020 21:39:14 +0000
Message-ID: <78640.rc379656742@nixpkgs.nixlore.dev>
In-Reply-To: <78640.rc377096460@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.rc377096460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r379656742
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -58,9 +58,8 @@ rec {
>       of the next function, and the last function returns the
>       final value.
>    */
> -  pipe = val: functions:
> -    let reverseApply = x: f: f x;
> -    in builtins.foldl' reverseApply val functions;

I initially moved the `let in` outside the arguments because it doesn't depend on them, which also makes it faster, after which it's
```nix
let reverseApply = x: f: f x;
in val: functions: builtins.foldl' reverseApply val functions
```

And with this we can save the allocation of two lambdas by just using the partially applied `builtins.foldl' reverseApply`, also making it faster if anything.

The type is documented in the docstring, so people shouldn't depend on the implementation for knowing this.

I think it should be fine to do here, it's just a minor improvement I noticed when wanting to use this function.
