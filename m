From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: install desktop file
Date: Mon, 11 Jan 2021 14:45:09 +0000
Message-ID: <86913.rc555095685@nixpkgs.nixlore.dev>
In-Reply-To: <86913.patch.0f76dd29969b@nixpkgs.nixlore.dev>
References: <86913@nixpkgs.nixlore.dev> <86913.patch.0f76dd29969b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86913#discussion_r555095685
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnujump/default.nix b/pkgs/games/gnujump/default.nix
> @@ -11,6 +20,11 @@ stdenv.mkDerivation rec {
>  
>    NIX_LDFLAGS = "-lm";
>  
> +  postInstall = ''
> +    install -Dm644 -t $out/share/applications ${desktopItem}/share/applications/*

Use `copyDesktopItems`
