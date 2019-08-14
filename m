From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: set favorite-apps
Date: Wed, 14 Aug 2019 20:19:36 +0000
Message-ID: <66638.rc314064418@nixpkgs.nixlore.dev>
In-Reply-To: <66638.patch.83c0b5f06ffb@nixpkgs.nixlore.dev>
References: <66638@nixpkgs.nixlore.dev> <66638.patch.83c0b5f06ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66638#discussion_r314064418
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -30,6 +31,9 @@ let
>         [org.gnome.desktop.screensaver]
>         picture-uri='${pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom}/share/artwork/gnome/nix-wallpaper-simple-dark-gray_bottom.png'
>  
> +       [org.gnome.shell]
> +       favorite-apps=[ 'org.gnome.Epiphany.desktop', 'evolution.desktop', 'org.gnome.Music.desktop', 'org.gnome.Photos.desktop', 'org.gnome.Nautilus.desktop', 'org.gnome.Software.desktop' ]

What happens if this gets redefined with `extraGSettingsOverrides` in the same file?
