From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 20:23:26 +0000
Message-ID: <66392.rc315394736@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315372573@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315372573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315394736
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

Well I mean they're preferential as in defaults don't make sense, It would be pretty pointless to set a theme engine and not a style.  Though I'm seeing how this would silently do nothing, how about some asserts?
