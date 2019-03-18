From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 18 Mar 2019 14:22:19 +0000
Message-ID: <57027.rc266463162@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266463162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/games/gnome-robots/default.nix b/pkgs/desktops/gnome-3/games/gnome-robots/default.nix
> @@ -1,26 +1,34 @@
> [...]
>    passthru = {
>      updateScript = gnome3.updateScript { packageName = "gnome-robots"; attrPath = "gnome3.gnome-robots"; };
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [
> +    pkgconfig meson ninja python3
> +    libxml2 gnome3.adwaita-icon-theme

Why move icons to `nativeBuildInputs`?
