From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamPackages.steam-udev: init at 1.0.0.51
Date: Fri, 28 Sep 2018 07:27:59 +0000
Message-ID: <47447.rc221162869@nixpkgs.nixlore.dev>
In-Reply-To: <47447.rc221157993@nixpkgs.nixlore.dev>
References: <47447@nixpkgs.nixlore.dev> <47447.rc221157993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47447#discussion_r221162869
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steam-udev.nix b/pkgs/games/steam/steam-udev.nix
> @@ -0,0 +1,19 @@
> [...]
> +  name= "steam-udev-${version}";
> +  version = lib.getVersion steamPackages.steam.name;
> +
> +  src = steamPackages.steam.src;
> + 
> +  installPhase = ''
> +    install -d $out/lib/udev/rules.d
> +    install -m644 lib/udev/rules.d/*.rules $out/lib/udev/rules.d

If you say it's a good way to do it I will do a new pull request
