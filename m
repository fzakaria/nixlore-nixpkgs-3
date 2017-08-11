From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Fri, 11 Aug 2017 22:27:08 +0000
Message-ID: <28053.rc132794974@nixpkgs.nixlore.dev>
In-Reply-To: <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r132794974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/3.24/core/gnome-control-center/default.nix
> @@ -40,7 +40,8 @@ stdenv.mkDerivation rec {
>  
>    preFixup = with gnome3; ''
>      gappsWrapperArgs+=(
> -      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:${sound-theme-freedesktop}/share"
> +      --prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules"

Another rebase artefact.
