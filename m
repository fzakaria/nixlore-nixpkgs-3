From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wrap gnome control center and online accounts
Date: Mon, 05 Jun 2017 18:39:05 +0000
Message-ID: <26305.rc120178993@nixpkgs.nixlore.dev>
In-Reply-To: <26305.rc119985872@nixpkgs.nixlore.dev>
References: <26305@nixpkgs.nixlore.dev> <26305.rc119985872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26305#discussion_r120178993
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix
> @@ -37,15 +37,6 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  preFixup = with gnome3; ''
> -    wrapProgram $out/bin/gnome-control-center \
> -      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
> -      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:${sound-theme-freedesktop}/share:$out/share:$out/share/gnome-control-center:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
> -    for i in $out/share/applications/*; do
> -      substituteInPlace $i --replace "gnome-control-center" "$out/bin/gnome-control-center"

Thanks for spotting, that was still needed. I added it back.
