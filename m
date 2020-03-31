From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qt: extend
Date: Tue, 31 Mar 2020 20:31:22 +0000
Message-ID: <80866.rc401196214@nixpkgs.nixlore.dev>
In-Reply-To: <80866.patch.e2238b3b6ef7@nixpkgs.nixlore.dev>
References: <80866@nixpkgs.nixlore.dev> <80866.patch.e2238b3b6ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80866#discussion_r401196214
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -242,9 +242,9 @@ in
> [...]
>  
>        # Harmonize Qt5 applications under Pantheon
> -      qt5.enable = true;
> -      qt5.platformTheme = "gnome";
> -      qt5.style = "adwaita";
> +      qt.enable = true;
> +      qt.platformTheme = "qgnomeplatform";
> +      qt.style.name = "adwaita";

You're missing the adwaita-qt theme package.
