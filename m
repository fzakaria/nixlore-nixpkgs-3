From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Mon, 20 Jan 2020 21:17:47 +0000
Message-ID: <72815.rc368728693@nixpkgs.nixlore.dev>
In-Reply-To: <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r368728693
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,76 @@
> [...]
> +      assertion = (
> +        (cfg.config == {} -> cfg.configFile != null) &&
> +        (cfg.configFile != null -> cfg.config == {})
> +      );
> +      message  = ''
> +        Please specify either
> +        'services.dnscrypt-proxy2.config' or
> +        'services.dnscrypt-proxy2.configFile'.

I don't think such assertions are a good idea, because if a module sets the `config` to something non-`{}`, there's no way for the user to set the config file without disabling/changing that other module directly. I think a better approach is to do

```nix
{
  config = mkIf cfg.enable {
    services.dnscrypt-proxy2.configFile = mkDefault toml;
    # ...
  };
}
```

This means it will use the generated file from the `config` option by default, but it lets the user override it by setting `configFile` directly. A comment explaining that in `configFile` would be nice then
