From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Mon, 06 Aug 2018 16:56:08 +0000
Message-ID: <44505.rc207960711@nixpkgs.nixlore.dev>
In-Reply-To: <44505.rc207748391@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.rc207748391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r207960711
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  makeWrapperArgs = "--prefix PYTHONPATH : $out/share/GScrabble/modules";
> +
> +  meta = with stdenv.lib; {
> +    description = "A crossword puzzle game";
> +    homepage = https://github.com/RaaH/gscrabble/;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.ciil ];

As this is another LGame, I'm guessing @bignaux used one of ltris or lbreakout2, which I maintain, as a template ;).
Edit: Wait, it's not an LGame. Either way, a game's a game, I'd say :D.
