From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Fri, 11 Aug 2017 22:21:09 +0000
Message-ID: <28053.rc132794243@nixpkgs.nixlore.dev>
In-Reply-To: <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r132794243
X-GitHub-Login: jtojnar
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

The memory commit should not be needed, it is already included in staging. I removed this superfluous change there.
