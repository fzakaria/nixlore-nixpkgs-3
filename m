From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-fillets-ng: install desktop file
Date: Wed, 13 Jan 2021 00:44:24 +0000
Message-ID: <86912.rc556189607@nixpkgs.nixlore.dev>
In-Reply-To: <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
References: <86912@nixpkgs.nixlore.dev> <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86912#discussion_r556189607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fish-fillets-ng/default.nix b/pkgs/games/fish-fillets-ng/default.nix
> @@ -10,18 +12,31 @@ stdenv.mkDerivation rec {
> [...]
>    };
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [SDL lua5_1 SDL_mixer SDL_image SDL_ttf];
> -  postInstall=''
> -    mkdir -p "$out/share/games/fillets-ng/"
> -    tar -xf ${data} -C "$out/share/games/fillets-ng/" --strip-components=1
> +
> +  nativeBuildInputs = [ pkgconfig copyDesktopItems ];

```suggestion
  nativeBuildInputs = [ pkg-config copyDesktopItems ];
```
