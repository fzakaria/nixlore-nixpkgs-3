From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: install desktop file
Date: Tue, 05 May 2020 12:17:54 +0000
Message-ID: <86913.rc420063955@nixpkgs.nixlore.dev>
In-Reply-To: <86913.patch.0f76dd29969b@nixpkgs.nixlore.dev>
References: <86913@nixpkgs.nixlore.dev> <86913.patch.0f76dd29969b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86913#discussion_r420063955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnujump/default.nix b/pkgs/games/gnujump/default.nix
> @@ -11,6 +11,88 @@ stdenv.mkDerivation rec {
> 
>    NIX_LDFLAGS = "-lm";
> 
> +  postInstall = ''
> +    mkdir -p $out/share/applications $out/share/pixmaps
> +
> +    cat > $out/share/applications/gnujump.desktop <<EOF
> +    [Desktop Entry]

There's an undocumented Nix function made for this: `makeDesktopItem`.
