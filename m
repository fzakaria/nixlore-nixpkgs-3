From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-fillets-ng: install desktop file
Date: Wed, 06 May 2020 14:39:08 +0000
Message-ID: <86912.rc420844383@nixpkgs.nixlore.dev>
In-Reply-To: <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
References: <86912@nixpkgs.nixlore.dev> <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86912#discussion_r420844383
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fish-fillets-ng/default.nix b/pkgs/games/fish-fillets-ng/default.nix
> @@ -13,8 +13,72 @@ stdenv.mkDerivation rec {
> [...]
> +    Categories=Game;LogicGame;
> +    Keywords=sokoban;puzzle;
> +    Keywords[bg]=сокобан;ребус;
> +    EOF
> +
> +    # Install game icon
> +    mkdir -p $out/share/pixmaps
> +    cat > $out/share/pixmaps/fish-fillets-ng.xpm <<'EOF'

This is just a static file, maybe we should fetch it or at least commit separately?
