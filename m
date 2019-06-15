From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-mpv: 0.13 -> 0.16
Date: Sat, 15 Jun 2019 23:42:38 +0000
Message-ID: <63179.rc294062648@nixpkgs.nixlore.dev>
In-Reply-To: <63179.patch.28070039aea7@nixpkgs.nixlore.dev>
References: <63179@nixpkgs.nixlore.dev> <63179.patch.28070039aea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63179#discussion_r294062648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-mpv/default.nix b/pkgs/applications/video/gnome-mpv/default.nix
> @@ -5,21 +5,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1fj5mr1dwd07jpnigk7z85xdm6yaf7spbvf60aj3mz12m05b1b2w";
>    };
>  
>    nativeBuildInputs = [ meson ninja python3 appstream-glib gettext pkgconfig desktop-file-utils wrapGAppsHook ];
>    buildInputs = [ epoxy glib gtk3 mpv ];
>  
>    enableParallelBuilding = true;

This is not necessary with Meson.
