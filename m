From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Mon, 16 Mar 2020 23:36:30 +0000
Message-ID: <82751.rc393368685@nixpkgs.nixlore.dev>
In-Reply-To: <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r393368685
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -93,7 +93,10 @@ rec {
>              res set._definedNames
>          else
>            res;
> -      result = { inherit options config; };
> +      result = {
> +        inherit options;
> +        config = removeAttrs config [ "_module" ];

```suggestion
        config = removeAttrs config [ "_module" ];
        inherit (config) _module;
```

For more consistent debugging across uses of the module system (NixOS, nix-darwin, arion, kubenix, haskell.nix, pre-commit-hooks.nix; probably more). Does not require custom copy/paste `debug._module` modules in all those places.
