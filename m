From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Thu, 18 Feb 2021 08:33:48 +0000
Message-ID: <83485.rc578223200@nixpkgs.nixlore.dev>
In-Reply-To: <83485.rc575925096@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev> <83485.rc575925096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#discussion_r578223200
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix b/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "emersion";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "12k92h9dmn1fyn8nzxk69cyv0gnb7g9gj7a66mw5dcl5zqnl07nc";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig wayland-protocols ];
> +  buildInputs = [ pipewire wayland elogind systemd libdrm ];

> is nix on non-systemd Linux distributions supported?

Nix is used by people on other distros that don't have systems. For example with home-manager. So it can be a consideration to have. If it's too much work I wouldn't hold the package back just for that. People on other systems are probably more likely to install xdg-desktop-portal-wlr using their system package manager instead.
