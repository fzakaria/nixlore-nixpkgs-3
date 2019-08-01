From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: use flathub desktop integration
Date: Thu, 01 Aug 2019 18:23:44 +0000
Message-ID: <65704.rc309835236@nixpkgs.nixlore.dev>
In-Reply-To: <65704.patch.2d307238defa@nixpkgs.nixlore.dev>
References: <65704@nixpkgs.nixlore.dev> <65704.patch.2d307238defa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65704#discussion_r309835236
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -66,15 +74,27 @@ in mkDerivation {
> [...]
> +    cp ${desktopIntegration}/us.zoom.Zoom.appdata.xml $out/share/appdata
> +
> +    # Icons
> +    icon_sizes=("64" "96" "128" "256")
> +
> +    for icon in ''${icon_sizes[*]}
> +    do
> +        mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps

In general, should we use two-space indents in scripts, to match the Nix convention?
