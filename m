From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucharmap: 3.18.2 -> 10.0.1
Date: Fri, 29 Sep 2017 13:16:16 +0000
Message-ID: <29885.rc141864970@nixpkgs.nixlore.dev>
In-Reply-To: <29885.rc141855818@nixpkgs.nixlore.dev>
References: <29885@nixpkgs.nixlore.dev> <29885.rc141855818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29885#discussion_r141864970
X-GitHub-Login: xzfc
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

Yea.
However, I'm not sure which files it should contain (different apps may require different ucd files), and should it be zipped or not.
For example, `gucharmap` requires `Unihan.zip` to be zipped, but the contents of `UCD.zip` (`Blocks.txt`, `UnicodeData.txt`, ...) should be not.
