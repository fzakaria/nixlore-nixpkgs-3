From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 21:38:52 +0000
Message-ID: <66392.rc315423413@nixpkgs.nixlore.dev>
In-Reply-To: <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315423413
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,102 @@
> [...]
> +  cfg = config.qt5;
> +
> +  determinePackages = platform: style:
> +    if (platform == "gnome" && style == "adwaita") then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
> +    else if (platform == "gtk2" && style != "adwaita") then [ pkgs.qtstyleplugins ]
> +    else throw "`qt5.platformTheme` ${platform} and `qt5.style` ${style} are not compatable.";
> +
> +  packages = determinePackages cfg.platformTheme cfg.style;

And I personally would inline `determinePackages`, there's not much to be gained from making this a function when it's only called once
