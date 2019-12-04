From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Wed, 04 Dec 2019 02:47:39 +0000
Message-ID: <72060.rc353526159@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340286784@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340286784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r353526159
X-GitHub-Login: lopsided98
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

This doesn't seem to cause manual rebuilds as far as I can tell, but I overrode the type description anyway so that it is more useful than `list of one of s`.
