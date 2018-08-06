From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Mon, 06 Aug 2018 10:23:08 +0000
Message-ID: <44496.rc207842199@nixpkgs.nixlore.dev>
In-Reply-To: <44496.rc207738709@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.rc207738709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207842199
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -0,0 +1,364 @@
> [...]
> +      example = "00";
> +      description =
> +        ''International prefix for server and all modems.'';
> +    };
> +
> +    package = mkOption {
> +      type = package;
> +      default = pkgs.hylafaxplus;

I would add it, when there are other alternatives to hylafaxplus available in nixpkgs. Otherwise overriding the package with an overlay should be sufficient.
