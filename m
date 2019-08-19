From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 20:15:13 +0000
Message-ID: <66392.rc315391507@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315373275@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315373275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315391507
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  cfg = config.qt5;
> +
> +  platformThemePackage = if cfg.platformTheme == "gnome"
> +    then pkgs.qgnomeplatform
> +    else pkgs.libsForQt5.qtstyleplugins;
> +
> +  stylePackage = if cfg.style == "adwaita"

Yeah, `platformTheme = "gnome"` and `style = "gtk2"` would result in a segmentation fault.
