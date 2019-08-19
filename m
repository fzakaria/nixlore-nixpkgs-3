From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 20:44:18 +0000
Message-ID: <66392.rc315403149@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315373275@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315373275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315403149
X-GitHub-Login: infinisil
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

Would be good to guard against this somehow then
