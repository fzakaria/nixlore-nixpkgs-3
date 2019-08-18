From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: fix malformed meta.maintainers
Date: Sun, 18 Aug 2019 19:46:44 +0000
Message-ID: <66842.rc314999689@nixpkgs.nixlore.dev>
In-Reply-To: <66842.rc314999468@nixpkgs.nixlore.dev>
References: <66842@nixpkgs.nixlore.dev> <66842.rc314999468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66842#discussion_r314999689
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
>      description = "D-Bus bridge for Assistive Technology Service Provider Interface (AT-SPI) and Accessibility Toolkit (ATK)";
>      homepage = https://gitlab.gnome.org/GNOME/at-spi2-atk;
>      license = licenses.lgpl2Plus; # NOTE: 2018-06-06: Please check the license when upstream sorts-out licensing: https://gitlab.gnome.org/GNOME/at-spi2-atk/issues/2
> -    maintainers = with maintainers; [ jtojnar gnome3.maintainers ];
> +    maintainers = with maintainers; [ jtojnar ] ++ gnome3.maintainers;

:rofl: I'd think jtojnar would have given up on NixOS if we ever reached that point.

Nothing strange should happen here if they've in this list twice?
