From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: init at 10.4j
Date: Tue, 10 Jul 2018 21:25:48 +0000
Message-ID: <43302.rc201500274@nixpkgs.nixlore.dev>
In-Reply-To: <43302.patch.96a6e1f5b5c7@nixpkgs.nixlore.dev>
References: <43302@nixpkgs.nixlore.dev> <43302.patch.96a6e1f5b5c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43302#discussion_r201500274
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperrogue/default.nix b/pkgs/games/hyperrogue/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  CPPFLAGS = "-I${SDL.dev}/include/SDL";
> +
> +  buildInputs = [ autoreconfHook SDL SDL_ttf SDL_gfx SDL_mixer libpng glew];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.roguetemple.com/z/hyper/";

Could you remove quotes (they are useless around url)?
