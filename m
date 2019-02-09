From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Sat, 09 Feb 2019 20:18:11 +0000
Message-ID: <55490.rc255312011@nixpkgs.nixlore.dev>
In-Reply-To: <55490@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r255312011
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tuxtyping/default.nix b/pkgs/games/tuxtyping/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig SDL SDL_image SDL_mixer SDL_ttf librsvg ];
> +
> +  configureFlags = [ "--without-sdlpango" ];
> +
> +  unpackPhase = "tar xf ${src}";
> +  sourceRoot = "tuxtype_w_fonts-${version}";
> +}

the `meta` attribute is missing.
