From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucharmap: 3.18.2 -> 10.0.1
Date: Fri, 29 Sep 2017 14:09:11 +0000
Message-ID: <29885.rc141877682@nixpkgs.nixlore.dev>
In-Reply-To: <29885.rc141855818@nixpkgs.nixlore.dev>
References: <29885@nixpkgs.nixlore.dev> <29885.rc141855818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29885#discussion_r141877682
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gucharmap/default.nix b/pkgs/desktops/gnome-3/core/gucharmap/default.nix
> @@ -12,16 +13,17 @@ stdenv.mkDerivation rec {
> [...]
> -    wrapProgram "$out/bin/gucharmap" \
> -      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:$out/share:$GSETTINGS_SCHEMAS_PATH"
> -  '';
> +  buildInputs = [ gtk3 intltool itstool glib appdata-tools
> +                  gnome3.yelp_tools libxml2 desktop_file_utils
> +                  gnome3.gsettings_desktop_schemas ];
> +
> +  unicode-data = callPackage ./unicode-data.nix {};

Arch package might be used as an inspiration: https://www.archlinux.org/packages/extra/any/unicode-character-database/.
