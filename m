From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Mon, 25 Nov 2019 19:33:12 +0000
Message-ID: <72060.rc350380341@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340286784@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340286784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r350380341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,163 @@
> [...]
> +      default = "";
> +    };
> +  };
> +
> +  datasetOptions = commonOptions // {
> +    useTemplate = mkOption {
> +      description = "Names of the templates to use for this dataset";
> +      type = types.nullOr (types.listOf (types.enum (attrNames cfg.templates)));

Yeah probably
