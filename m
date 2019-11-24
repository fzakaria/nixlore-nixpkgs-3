From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Sun, 24 Nov 2019 23:42:50 +0000
Message-ID: <72060.rc349956818@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340286784@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340286784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r349956818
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

Is this also one of those situations where changing `templates` will cause unintended manual rebuilds?
