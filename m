From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Mon, 13 Apr 2020 21:49:23 +0000
Message-ID: <85169.rc407741658@nixpkgs.nixlore.dev>
In-Reply-To: <85169.patch.5107b24c83a4@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.patch.5107b24c83a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r407741658
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -1,76 +1,91 @@
> [...]
> +    icu              # icu-i18n required by libvisio-0.1, libcdr-0.1
> +    libwpd           # libwpd-0.10 required by libwpg-0.3
> +    libxkbcommon     # xkbcommon required by gdk-3.0
> +    epoxy            # epoxy required by gdk-3.0
> +    dbus             # dbus-1 required by atk-bridge-2.0
> +    at-spi2-core     # atspi-2 required by atk-bridge-2.0
> +    at-spi2-atk      # atspi-2 required by atk-bridge-2.0
> +    libXtst          # xtst required by atspi-2

if these are in `Requires` for pkg-config, it will need them. I'm not sure all of these are propagatedBuildInputs in their respective packages, so that may by why you had to add them for pkgconfig to work.
