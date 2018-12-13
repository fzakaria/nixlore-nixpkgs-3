From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.nautilus: fix thumbnail generation
Date: Thu, 13 Dec 2018 11:38:42 +0000
Message-ID: <51933.rc241367903@nixpkgs.nixlore.dev>
In-Reply-To: <51933.rc241364514@nixpkgs.nixlore.dev>
References: <51933@nixpkgs.nixlore.dev> <51933.rc241364514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51933#discussion_r241367903
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/nautilus/default.nix b/pkgs/desktops/gnome-3/core/nautilus/default.nix
> @@ -13,11 +16,14 @@ in stdenv.mkDerivation rec {
> [...]
> +    meson ninja pkgconfig libxml2 gettext python3 wrapGAppsHook
> +    desktop-file-utils
> +  ];
>  
>    buildInputs = [
>      glib-networking shared-mime-info libexif gtk exempi libnotify libselinux
> -    tracker tracker-miners gnome-desktop gexiv2 libseccomp
> +    tracker tracker-miners gnome-desktop gexiv2 libseccomp bubblewrap

ah, duh :)
