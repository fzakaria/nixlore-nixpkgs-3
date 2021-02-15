From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Mon, 15 Feb 2021 03:30:40 +0000
Message-ID: <83485.rc575925096@nixpkgs.nixlore.dev>
In-Reply-To: <83485.patch.b57e94e5b18d@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev> <83485.patch.b57e94e5b18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#discussion_r575925096
X-GitHub-Login: tadeokondrak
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

`elogind` is an alternative to `libsystemd` if the distribution doesn't use systemd, I don't think this dependency is used here.
