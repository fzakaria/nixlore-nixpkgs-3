From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 21:45:49 +0000
Message-ID: <42669.rc198651410@nixpkgs.nixlore.dev>
In-Reply-To: <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev> <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#discussion_r198651410
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,4 +175,52 @@ rec {
>                           else "<λ:{${showFnas}}>"
>      else abort "toPretty: should never happen (v = ${v})";
> 
> +  # PLIST handling
> +
> +  toPLIST = x: ''

`toX` functions should all take an attrset before the input value, which is an attribute set of options (possibly added in the future). So

```
toPlist = {}: x: ''
```

I think `plist` is normally written with small letters (going by the [wiki article](https://en.wikipedia.org/wiki/Property_list)), so I’d camel case.

The next step is thinking about all parts of the generator and moving everything that is not fixed by the generated format into an option. For example `mkINI` doesn’t specify how to format names in section headers (mainly what escaping is used, `mkSectionName`) and does not fix how key-value-pairs look, only the fact that they exist (the formatting of them is relayed to `mkKeyValueDefault`, another generator).
