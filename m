From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Sat, 18 Aug 2018 14:20:28 +0000
Message-ID: <44923.rc211077204@nixpkgs.nixlore.dev>
In-Reply-To: <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r211077204
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -6,25 +6,50 @@ let
> [...]
> +          Whether to enable debug logging.
> +        '';
> +      };
> +
> +      configFile = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = "the thermald manual configuration file.";

There are 2 common options for modules in NixOS:
- `configFile`, type `nullOr path`, represents the path to the config file
- `extraConfig`, type `lines`, represents the contents of the config file, will be appended to a generated one.

Since it doesn't make much sense to have `extraConfig` here (because appending to valid xml makes it invalid), I think it might be best to just have the `configFile` option with the path type.

It's still easily possible to convert a string to a path by doing
```nix
services.thermald.configFile = builtins.toFile "thermald.conf" ''
  <foo>
  ...
  </foo>
''
```
