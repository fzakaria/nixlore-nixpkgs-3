From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Mon, 04 Jun 2018 07:40:23 +0000
Message-ID: <41365.rc192649814@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r192649814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -
> -  doCheck = false; # needs dbus daemon
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ at-spi2-core atk dbus glib libxml2 ];
>  
>    meta = with stdenv.lib; {
> +    description = "D-Bus bridge for Assistive Technology Service Provider Interface (AT-SPI) and Accessibility Toolkit (ATK)";
> +    homepage = "https://gitlab.gnome.org/GNOME/at-spi2-atk";

No need to wrap the URL in quotes.
