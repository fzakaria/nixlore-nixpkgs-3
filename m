From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Mon, 20 Jan 2020 21:19:14 +0000
Message-ID: <72815.rc368729088@nixpkgs.nixlore.dev>
In-Reply-To: <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r368729088
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,76 @@
> [...]
> +      default = {};
> +    };
> +
> +    configFile = mkOption {
> +      description = ''
> +        Path to TOML config file. See: https://git.io/fxBne
> +      '';
> +      example = literalExample "/etc/dnscrypt-proxy/dnscrypt-proxy.toml";

This shouldn't use `literalExample`, since you'll want to have this as a string, not a Nix path (which get copied to the store on build time)
