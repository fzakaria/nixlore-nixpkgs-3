From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 20:31:28 +0000
Message-ID: <64309.rc304105631@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304105631
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,112 @@
> [...]
> +    if builtins.isFloat v then toString v
> +    else if isList v then "[ " + concatMapStringsSep ", " (toConf {}) v + " ]"
> +    else if isAttr && isString v then toString v
> +    else generators.toPretty {} v;
> +
> +  clightConf = {
> +    inherit (config.location) latitude longitude;
> +    gamma_temp = with cfg.temperature; [ day night ];

You can set these values in the `config` section of the module:

```nix
{
  config = {
    services.clight.settings = {
      location.latitude = mkDefault config.location.latitude;
      location.longitude = mkDefault config.location.longitude;
      gamma_temp = mkDefault [ cfg.temperature.day cfg.temperature.night ];
    };
  };
}
```

(`mkDefault` such that the user can override the values directly through `.settings` if they want to)
