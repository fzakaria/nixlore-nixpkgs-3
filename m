From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/bitwig
Date: Wed, 21 Nov 2018 23:40:20 +0000
Message-ID: <50652.rc235567509@nixpkgs.nixlore.dev>
In-Reply-To: <50652.patch.dedf30e707de@nixpkgs.nixlore.dev>
References: <50652@nixpkgs.nixlore.dev> <50652.patch.dedf30e707de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50652#discussion_r235567509
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/libxkbcommon_7.nix b/pkgs/development/libraries/libxkbcommon/libxkbcommon_7.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  mesonFlags = [
> +    "-Denable-wayland=false"
> +    "-Dxkb-config-root=${xkeyboard_config}/etc/X11/xkb"
> +    "-Dx-locale-root=${libX11.out}/share/X11/locale"
> +  ];
> +
> +  doCheck = false; # fails, needs unicode locale

Can't reproduce locally.
