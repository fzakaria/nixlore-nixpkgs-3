From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Wed, 15 Jan 2020 22:48:07 +0000
Message-ID: <77252.rc367148232@nixpkgs.nixlore.dev>
In-Reply-To: <77252.patch.1393e8bf9ea5@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.patch.1393e8bf9ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r367148232
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    config = mkOption {
> +      example = ''
> +        [[interfaces]]
> +        name = "eth0"
> +        send_advertisements = true
> +      '';
> +      type = types.lines;

For NixOS/rfcs#42, having this be `configFile` instead would be better (taking a path instead of a string), because then this later allows to add nice merging behavior without having to deprecate such a `config` option.

And with this being a path it's still easy to assign a string with
```nix
configFile = pkgs.writeText "foo" ''
  [[interfaces]]
  ...
''
```
