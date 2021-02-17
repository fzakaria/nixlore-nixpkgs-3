From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Wed, 17 Feb 2021 15:13:19 +0000
Message-ID: <83485.rc577693291@nixpkgs.nixlore.dev>
In-Reply-To: <83485.rc575925096@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev> <83485.rc575925096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#discussion_r577693291
X-GitHub-Login: minijackson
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

That's true, good catch! You can even see it [here](https://github.com/emersion/xdg-desktop-portal-wlr/blob/cf3e02695e3d54de142b7b1b9740fb2776be1fc4/include/xdpw.h#L5-L11), I'll try to keep that in mind in my next PRs
