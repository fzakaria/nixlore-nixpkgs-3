From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 19:35:57 +0000
Message-ID: <66392.rc315376683@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315372573@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315372573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315376683
X-GitHub-Login: worldofpeace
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

> Would it make sense to only use mkIf cfg.enable { ... } and remove the nullOr for platformTheme and style? This way if people do enable = true;, NixOS will automatically tell them they need to set those other two options.

Possibly, I'll see.

> A default for those options might be appropriate too

I'm pretty sure `platformTheme` and `style` in this module is completely preferential. A plasma user would be using `breeze` and that DE enforces it default.
