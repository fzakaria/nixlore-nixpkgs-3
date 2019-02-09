From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Sat, 09 Feb 2019 19:33:03 +0000
Message-ID: <55490.rc255310563@nixpkgs.nixlore.dev>
In-Reply-To: <55490.r201875160@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.r201875160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r255310563
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tuxtyping/default.nix b/pkgs/games/tuxtyping/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "078jvjizycra4b7wp784gc19jnn4jm125939pqip1pwn5rm95c20";
> +  };
> +
> +  patchPhase = ''
> +    patchShebangs data/scripts/sed-linux.sh
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig SDL SDL_image SDL_mixer SDL_ttf librsvg ];

Dependencies that are run during build should go to `nativeBuildInputs`, runtime dependencies go to `buildInputs`:

```suggestion
  nativeBuildInputs = [ pkgconfig ];
  buildInputs = [ SDL SDL_image SDL_mixer SDL_ttf librsvg ];
```
