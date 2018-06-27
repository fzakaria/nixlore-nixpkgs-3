From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 21:50:49 +0000
Message-ID: <42669.rc198652673@nixpkgs.nixlore.dev>
In-Reply-To: <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev> <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#discussion_r198652673
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,4 +175,52 @@ rec {
> [...]
> +  pprExpr = ind: x: with builtins;
> +    if isNull x then "" else
> +    if isBool x then pprBool ind x else
> +    if isInt x then pprInt ind x else
> +    if isString x then pprStr ind x else
> +    if isList x then pprList ind x else
> +    if isAttrs x then pprAttrs ind x else
> +    throw "invalid plist type";

The error message should mirror the other pattern matching error messages in this module, namely:

```
    else abort "toPretty: should never happen (v = ${v})";
```

and 

```
    let err = t: v: abort
          ("generators.mkValueStringDefault: " +
           "${t} not supported: ${toPretty {} v}");
```

And now that I see them, they can you edit factor out the error function from the second and make all say:

```
"generators.${name}: this value is not supported: ${toPretty {} v}"
```

? :)
