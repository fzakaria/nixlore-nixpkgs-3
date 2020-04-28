From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome and Pantheon: install nixos wallpapers
Date: Tue, 28 Apr 2020 03:18:33 +0000
Message-ID: <86163.rc416296449@nixpkgs.nixlore.dev>
In-Reply-To: <86163.patch.62587f43ddf8@nixpkgs.nixlore.dev>
References: <86163@nixpkgs.nixlore.dev> <86163.patch.62587f43ddf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86163#discussion_r416296449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
> @@ -3,12 +3,18 @@
> [...]
>  
>        installPhase = ''
> +        # GNOME
> +        mkdir -p $out/share/backgrounds/nixos
> +        ln -s $src $out/share/backgrounds/nixos/${src.name}
> +
> +        # TODO: is this path still needed?
>          mkdir -p $out/share/artwork/gnome

Do not see `artwork` used within path when searching g-c-c. Googling "/usr/share/artwork/gnome" shows no results, without `gnome` only few mentions but none of them look official. We might want to keep this for backwards compatibility, though.
