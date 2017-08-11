From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Fri, 11 Aug 2017 21:41:47 +0000
Message-ID: <28053.rc132789006@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc132604364@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc132604364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r132789006
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/gnome-system-monitor/default.nix b/pkgs/desktops/gnome-3/3.24/core/gnome-system-monitor/default.nix
> @@ -10,16 +10,19 @@ stdenv.mkDerivation rec {
> [...]
> -                  gnome3.gsettings_desktop_schemas ];
> +                  gnome3.gsettings_desktop_schemas systemd ];
>  
>    preFixup = ''
> -    gappsWrapperArgs+=(
> -      --prefix XDG_DATA_DIRS : "${gtk3.out}/share:${gnome3.gnome_themes_standard}/share"
> -    )
> +    wrapProgram "$out/bin/gnome-system-monitor" \

Rebasing someone else's branch against master on top of staging is quite confusing :sweat:
