From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 16:45:35 +0000
Message-ID: <18380.rc85969093@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85969093
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -236,6 +306,8 @@ rec {
>              args = { name = ""; }; }).options;
>          getSubModules = opts';
>          substSubModules = m: submodule m;
> +        # disabling type merging for submodules
> +        typeMerge = f: f': null;

I highly doubt this would work with the current NixOS modules, as we at least use that for the `fileSystems`.

Currently the merging process of submodules is handled by `mergeOptionDecls`, but we still expects to be able to merge the type.  The `opts` value is similar to the list of enumerated values of the `enum` type, but as the submodules are extracted, I guess you could just define the following `functor`:

``` nix
{
  functor = (defaultFunctor name) // {
    # Merging of submodules is done as part of mergeOptionDecls, as we have to annotate
    # each submodule with its location.
    payload = [];
    binOp = lhs: rhs: [];
  };
}
```
