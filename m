From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 20:46:59 +0000
Message-ID: <66392.rc315404261@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315372573@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315372573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315404261
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,108 @@
> [...]
> +            </varlistentry>
> +          </variablelist>
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf (cfg.enable == true && cfg.platformTheme != null && cfg.style != null) {

Ah actually no defaults are needed if the options are just unset, so just removing the `nullOr` and the default, then users are forced to set something when they `enable = true;`. That sounds the most reasonable
