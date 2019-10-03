From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Thu, 03 Oct 2019 01:39:35 +0000
Message-ID: <70276.rc330835475@nixpkgs.nixlore.dev>
In-Reply-To: <70276.rc330772843@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev> <70276.rc330772843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#discussion_r330835475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/theming.nix b/nixos/modules/config/theming.nix
> @@ -0,0 +1,320 @@
> [...]
> +        theme = mkOption {
> +          type = types.nullOr themeType;
> +          default = null;
> +          description = "The GTK+3 theme to use.";
> +        };
> +      };
> +
> +      qt5 = {

@worldofpeace I plan to add support for gtk2 and qt4 (e.g. GIMP still uses gtk2 and we still have qt4 packages), it will be probably simpler to keep it in one place then
