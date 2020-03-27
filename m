From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchwork: fix GTK file selection dialog
Date: Fri, 27 Mar 2020 06:38:53 +0000
Message-ID: <83410.rc399061407@nixpkgs.nixlore.dev>
In-Reply-To: <83410.rc398945595@nixpkgs.nixlore.dev>
References: <83410@nixpkgs.nixlore.dev> <83410.rc398945595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83410#discussion_r399061407
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -29,16 +30,20 @@ let
> [...]
> -      cp ${desktopItem}/share/applications/* $out/share/applications/
> -    '';
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +
> +  buildCommand = ''
> +    makeWrapper "${binary}/bin/ssb-patchwork" "$out/bin/ssb-patchwork" \
> +      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \

I would prefer an automatic solution but it doesn't work here.
