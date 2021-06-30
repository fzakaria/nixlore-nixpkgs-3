From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Wed, 30 Jun 2021 02:55:45 +0000
Message-ID: <83904.rc661093432@nixpkgs.nixlore.dev>
In-Reply-To: <83904.rc661038370@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.rc661038370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r661093432
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -10,94 +10,64 @@ let
> [...]
>        description = "Names of the templates to use for this dataset.";
> -      type = (types.listOf (types.enum (attrNames cfg.templates))) // {
> -        description = "list of template names";
> -      };
> +      type = types.listOf (types.enum (attrNames cfg.templates));
>        default = [];
>      };
> +    useTemplate = use_template;

@SuperSandro2000 AFAICS `mkRenamedOptionModule` does not work for options in `submodule`s, that's why I've used `mkAliasDefinitions` instead.
