From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 18 Mar 2018 10:56:17 +0000
Message-ID: <37252.rc175284813@nixpkgs.nixlore.dev>
In-Reply-To: <37252.rc175279147@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.rc175279147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175284813
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types-simple.nix b/lib/types-simple.nix
> @@ -0,0 +1,457 @@
> [...]
> +  any = mkScalar {
> +    name = "any";
> +    description = "any type";
> +    check = lib.const true;
> +  };
> +
> +  # the type with exactly one inhabitant
> +  unit = mkScalar {

Similar to `void` this doesn’t seem useful at first, but it’s even more elementar than `bool` in a sense; e.g. the `void` you find in languages like `C(++)` is really a `unit`.

A great use-case is for sum types:

```nix
let mode = sum { off = unit; level = int; };
in checkType mode { off = {}; }
```

which corresponds to the Haskell type:

```haskell
data Mode = Off | Level Int
```
