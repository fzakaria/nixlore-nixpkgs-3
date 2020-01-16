From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Thu, 16 Jan 2020 18:14:48 +0000
Message-ID: <77252.rc367573221@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc367571988@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc367571988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r367573221
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  options.services.corerad = {
> +    enable = mkEnableOption "CoreRAD IPv6 NDP RA daemon";
> +
> +    configFile = mkOption {
> +      type = types.path;
> +      example = "${pkgs.corerad}/etc/corerad/corerad.toml";

Or actually, I guess this is even better:
```nix
{
  example = literalExample "\"\${pkgs.corerad}/etc/corerad/corerad.toml\"";
}
```

We really need some better guidelines for this..
