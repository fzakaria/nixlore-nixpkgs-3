From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Mon, 13 Apr 2020 21:52:27 +0000
Message-ID: <85169.rc407742988@nixpkgs.nixlore.dev>
In-Reply-To: <85169.rc407741658@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.rc407741658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r407742988
X-GitHub-Login: prusnak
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

My thoughts as well. That's why I prepared the full list, because I think these really belong into `propagatedBuildInputs` of the respective packages.
