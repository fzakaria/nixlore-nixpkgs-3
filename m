From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcompris: use Qt mkDerivation
Date: Thu, 29 Aug 2019 00:45:54 +0000
Message-ID: <67604.rc318847773@nixpkgs.nixlore.dev>
In-Reply-To: <67604.rc318571045@nixpkgs.nixlore.dev>
References: <67604@nixpkgs.nixlore.dev> <67604.rc318571045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67604#discussion_r318847773
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcompris/default.nix b/pkgs/games/gcompris/default.nix
> @@ -1,37 +1,54 @@
> [...]
>    postInstall = ''
> -    # install .desktop and icon file
> -    mkdir -p $out/share/applications/
> -    mkdir -p $out/share/icons/hicolor/256x256/apps/
> -    cp ../org.kde.gcompris.desktop $out/share/applications/gcompris.desktop
> -    cp -r ../images/256-apps-gcompris-qt.png $out/share/icons/hicolor/256x256/apps/gcompris-qt.png
> +    install -Dm444 ../org.kde.gcompris.desktop        $out/share/applications/gcompris.desktop
> +    install -Dm444 ../images/256-apps-gcompris-qt.png $out/share/icons/hicolor/256x256/apps/gcompris-qt.png

`/share/metainfo`
