From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 19:24:51 +0000
Message-ID: <66392.rc315372573@nixpkgs.nixlore.dev>
In-Reply-To: <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315372573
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

Would it make sense to only use `mkIf cfg.enable { ... }` and remove the `nullOr` for `platformTheme` and `style`? This way if people do `enable = true;`, NixOS will automatically tell them they need to set those other two options. A default for those options might be appropriate too
