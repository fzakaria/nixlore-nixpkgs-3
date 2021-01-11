From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-fillets-ng: install desktop file
Date: Mon, 11 Jan 2021 15:47:47 +0000
Message-ID: <86912.rc555140709@nixpkgs.nixlore.dev>
In-Reply-To: <86912.rc420844383@nixpkgs.nixlore.dev>
References: <86912@nixpkgs.nixlore.dev> <86912.rc420844383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86912#discussion_r555140709
X-GitHub-Login: iblech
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

@7c6f434c Good idea. Back then I was (unjustifiedly) scared, not knowing offhand how it would work. But of course it's rather easy, the new force-push has the icon as a separate file.

@SuperSandro2000 Indeed, thanks, I didn't know it back then but do know. The new force-push uses makeDesktopItem and copyDesktopItems. :-)
