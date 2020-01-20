From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Mon, 20 Jan 2020 21:18:41 +0000
Message-ID: <72815.rc368728946@nixpkgs.nixlore.dev>
In-Reply-To: <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r368728946
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    configFile = mkOption {
> +      description = ''
> +        Path to TOML config file. See: https://git.io/fxBne
> +      '';
> +      example = literalExample "/etc/dnscrypt-proxy/dnscrypt-proxy.toml";
> +      type = types.nullOr types.path;
> +      default = null;

Then there's also no need to allow `null` in the type
