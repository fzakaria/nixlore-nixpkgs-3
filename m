From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Tue, 15 Aug 2017 20:55:59 +0000
Message-ID: <28053.rc133301264@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc132794922@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc132794922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r133301264
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/gnome-contacts/default.nix b/pkgs/desktops/gnome-3/3.24/core/gnome-contacts/default.nix
> @@ -21,14 +21,15 @@ stdenv.mkDerivation rec {
> [...]
>  
>    preFixup = ''
>      gappsWrapperArgs+=(
> -      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share"
> -    )
> +      --prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules")
> +    gappsWrapperArgs+=(
> +      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share")

removed GIO_EXTRA_MODULES bit
