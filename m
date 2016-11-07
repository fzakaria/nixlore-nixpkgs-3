From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Make config an attribute set
Date: Mon, 07 Nov 2016 11:24:01 +0000
Message-ID: <20218.rc86756680@nixpkgs.nixlore.dev>
In-Reply-To: <20218.patch.bb5f06417f2f@nixpkgs.nixlore.dev>
References: <20218@nixpkgs.nixlore.dev> <20218.patch.bb5f06417f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20218#discussion_r86756680
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -354,6 +328,18 @@ in
>          ";
>        };
>  
> +      config = mkOption {
> +        type = with types; attrsOf (either bool (either str (listOf str)));

This feel like a little wild type, `types.attrs` might be enough and could provide more appropriate declaration merging than `either`.

The approach used in the [influxdb module](https://github.com/NixOS/nixpkgs/blob/0906a0f19718605a8074c1c1bf0b3368f8e0d09c/nixos/modules/services/databases/influxdb.nix#L8-L97) for a similar setting, defining a configuration attribute set and update with an `attrs` option, might interest you as it can be a good trade-off of verbosity and complexity.
Or there is the possibility to use a `submodule` to enforce the type checking, but at the cost of verbosity.
