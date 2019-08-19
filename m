From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 19:44:51 +0000
Message-ID: <66392.rc315380114@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315372573@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315372573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315380114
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

I see, maybe then a
```nix
{
  config = mkIf cfg.enable (mkMerge [
    (mkIf (cfg.platformTheme != null) {
      # ... cfg.platformTheme stuff
    })
    (mkIf (cfg.style != null) {
      # ... cfg.style stuff
    })
  ]);
}
```
