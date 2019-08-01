From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: use flathub desktop integration
Date: Thu, 01 Aug 2019 16:43:46 +0000
Message-ID: <65704.rc309794119@nixpkgs.nixlore.dev>
In-Reply-To: <65704.rc309787473@nixpkgs.nixlore.dev>
References: <65704@nixpkgs.nixlore.dev> <65704.rc309787473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65704#discussion_r309794119
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -66,15 +74,27 @@ in mkDerivation {
> [...]
> -  }).buildCommand + ''
> +  postInstall = ''
> +    mkdir -p $out/share/{applications,appdata,icons}
> +
> +    # Desktop File
> +    cp ${desktopIntegration}/us.zoom.Zoom.desktop $out/share/applications
> +    substituteInPlace $out/share/applications/us.zoom.Zoom.desktop \
> +        --replace "Exec=zoom" "Exec=$out/bin/zoom-us"

We definitely need some docs on guidelines for freedesktop things, and I think that would be one of them.
PATH-based Exec's have been a problem in the past when it needs some executable that
would be in `glib.dev` for example.
