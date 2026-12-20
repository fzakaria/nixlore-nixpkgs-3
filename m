From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Sun, 20 Dec 2026 17:11:50 +0000
Message-ID: <600487.rc4994080760@nixpkgs.nixlore.dev>
In-Reply-To: <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4994080760
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220171150.UKPX1ZQ7I0MZ-vW-zcjZCsCT9yEFJ8ES36ikspb0pGs@z>

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -10,7 +10,67 @@ let
>    defaultGroup = "tuwunel";
> 
>    format = pkgs.formats.toml { };
> -  configFile = format.generate "tuwunel.toml" cfg.settings;
> +  # renamed top-level options (tuwunel 1.x) to the nested options (tuwunel 2.x, see https://matrix-construct.github.io/tuwunel/configuration/examples.html)
> +  # for each item of renames, if settings.global.${item.name} is set, then settings.global.<${item.value}...> will be removed so that the default doesn't conflict with it
> +  # for example, if settings.global.address is set in a legacy config, then settings.global.http.listen.address, which would be set to a default by the submodule option definition and conflict with the former, will be removed from the settings

If we apply h7x4's suggestion, we'll also need to update this comment to say we automatically rename old→new with `mkRenamedOptionModule`.
