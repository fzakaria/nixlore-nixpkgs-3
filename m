From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 21 Aug 2018 07:36:26 +0000
Message-ID: <44086.rc211505528@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r211505528
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -0,0 +1,155 @@
> [...]
> +      type = types.str;
> +      default = "/var/lib/paperless";
> +      description = "Directory to store the Paperless data.";
> +    };
> +
> +    consumptionDir = mkOption {
> +      type = with types; nullOr str;
> +      default = null;

Set it to the default value mentioned in the description and remove the if-clause below.
