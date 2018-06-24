From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: per-interface port options
Date: Sun, 24 Jun 2018 13:44:50 +0000
Message-ID: <41222.rc197640462@nixpkgs.nixlore.dev>
In-Reply-To: <41222.patch.c60c8aa759b7@nixpkgs.nixlore.dev>
References: <41222@nixpkgs.nixlore.dev> <41222.patch.c60c8aa759b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41222#discussion_r197640462
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -372,133 +300,221 @@ in
> [...]
> +      };
> +
> +      interfaces = mkOption {
> +        default = {
> +          default = mapAttrs (name: value: cfg."${name}") commonOptions;
> +        };
> +        type = with types; attrsOf (submodule [ { options = commonOptions; } ]);
> +        description = "Interface-specific open ports. Setting this value will override all values of the networking.firewall.allowed* options.";

I meant with `''` quotes same as the other options, and the option `networking.firewall.allowed*` should be wrapped in at least `<literal></literal>`, also 80 chars max line length same as the other options.
