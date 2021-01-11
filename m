From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: install desktop file
Date: Mon, 11 Jan 2021 15:05:10 +0000
Message-ID: <86913.rc555110221@nixpkgs.nixlore.dev>
In-Reply-To: <86913.rc555095685@nixpkgs.nixlore.dev>
References: <86913@nixpkgs.nixlore.dev> <86913.rc555095685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86913#discussion_r555110221
X-GitHub-Login: iblech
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

Oh, awesome, thank you for the tip! That's a nice handy tool. Fixed.
