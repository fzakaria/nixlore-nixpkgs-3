From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 0.4.0 -> 0.5.1
Date: Sat, 16 Jun 2018 08:03:15 +0000
Message-ID: <42079.rc195897465@nixpkgs.nixlore.dev>
In-Reply-To: <42079.rc195897387@nixpkgs.nixlore.dev>
References: <42079@nixpkgs.nixlore.dev> <42079.rc195897387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42079#discussion_r195897465
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
> @@ -1,29 +1,25 @@
> [...]
> +  cargoSha256 = "0qr999hwrqn7a4n4kvbrpli7shxp9jchj8csxzsw951qmzq32qwv";
>  
> -  postInstall = ''
> +  # needed because alsaUtils is an optional runtime dependency
> +  postInstall = lib.optionalString (alsaUtils != null) ''
>      wrapProgram $out/bin/dwm-status \
> -      --prefix "PATH" : "${stdenv.lib.makeBinPath runtimeDeps}"
> +      --prefix "PATH" : "${alsaUtils}/bin"

Yes, I set the root window name via libX11
