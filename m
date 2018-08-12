From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Sun, 12 Aug 2018 02:34:37 +0000
Message-ID: <44919.rc209441775@nixpkgs.nixlore.dev>
In-Reply-To: <44919.patch.4142020e459b@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev> <44919.patch.4142020e459b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#discussion_r209441775
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -0,0 +1,92 @@
> [...]
> +      type = types.package;
> +      default = pkgs.undervolt;
> +      defaultText = "pkgs.undervolt";
> +      description = ''
> +        undervolt derivation to use.
> +      '';
> +    };
> +

~~(In the following options) it might be better to drop the `Offset` suffix from the option names, pretty redundant and they're all offsets, except for `enable` and `package`.~~ Disregard that as there are more than voltage offsets.

It may be worthwhile to look into supporting other options like `--temp`
