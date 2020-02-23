From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Sun, 23 Feb 2020 04:17:21 +0000
Message-ID: <80402.rc382962507@nixpkgs.nixlore.dev>
In-Reply-To: <80402.rc382959320@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.rc382959320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r382962507
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    install -m 444 -D ${appimageContents}/Ripcord_Icon.png \
> +      $out/share/icons/hicolor/512x512/apps/ripcord.png
> +  '';
> +
> +  profile = ''
> +    export LC_ALL=C.UTF-8
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
> +  '';

@cole-h Ahh, now I understand you. It wasn't suggested :+1:  Sorry if we confused you @bqv
