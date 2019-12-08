From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mame: 0.215 -> 0.216
Date: Sun, 08 Dec 2019 21:08:34 +0000
Message-ID: <74722.rc355214857@nixpkgs.nixlore.dev>
In-Reply-To: <74722.rc355212019@nixpkgs.nixlore.dev>
References: <74722@nixpkgs.nixlore.dev> <74722.rc355212019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74722#discussion_r355214857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
> @@ -20,30 +22,40 @@ in mkDerivation {
> [...]
> +
>    buildInputs = [ SDL2 SDL2_ttf alsaLib qtbase libXinerama ];
> -  nativeBuildInputs = [ python pkgconfig which ];
> +  nativeBuildInputs = [ python pkgconfig which makeWrapper ];
>  
> -  installPhase = ''
> -    dest=$out/opt/mame
> +  patches = [ ./emuopts.patch ];

@Lassulus Done, thanks!
