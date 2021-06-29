From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Tue, 29 Jun 2021 23:56:54 +0000
Message-ID: <83904.rc661038370@nixpkgs.nixlore.dev>
In-Reply-To: <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r661038370
X-GitHub-Login: SuperSandro2000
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

I was more thinking of https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/default.nix#L681
