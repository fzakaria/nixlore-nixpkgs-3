From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 16:04:17 +0000
Message-ID: <18380.rc85960110@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85960110
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -52,29 +99,39 @@ rec {
> [...]
> -    separatedString = sep: mkOptionType {
> -      name = "string";
> +    separatedString = sep: mkOptionType rec {
> +      name = "separatedString";
> +      description = "string";
>        check = isString;
>        merge = loc: defs: concatStringsSep sep (getValues defs);
> +      functor = (defaultFunctor name) // { inherit sep; };

`sep` does not have any meaning as part of a `functor`.  I think what you could do is:

``` nix
{
  functor = (defaultFunctor name) // {
    payload = sep;
    binOp = sepLhs: sepRhs:
       if sepLhs == sepRhs then sepLhs
       else null;
  };
}
```
