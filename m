From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Tue, 15 Aug 2017 20:52:01 +0000
Message-ID: <28053.rc133300280@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc132794243@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc132794243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r133300280
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/apps/seahorse/default.nix b/pkgs/desktops/gnome-3/3.24/apps/seahorse/default.nix
> @@ -16,11 +16,12 @@ stdenv.mkDerivation rec {
> [...]
>                    gdk_pixbuf gnome3.defaultIconTheme librsvg gpgme
> -                  libsecret avahi libsoup p11_kit vala_0_32
> +                  libsecret avahi libsoup p11_kit vala_0_32 gnome3.dconf
>                    openssh ];
>  
>    preFixup = ''
>      gappsWrapperArgs+=(
> +      --prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules"

Does that mean I can remove all changes from seahorse/default.nix?
