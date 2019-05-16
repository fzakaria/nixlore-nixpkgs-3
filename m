From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adom: Rewrite derivation, add ascii-only variant
Date: Thu, 16 May 2019 13:56:35 +0000
Message-ID: <61543.rc284719315@nixpkgs.nixlore.dev>
In-Reply-To: <61543.rc284608653@nixpkgs.nixlore.dev>
References: <61543@nixpkgs.nixlore.dev> <61543.rc284608653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61543#discussion_r284719315
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
> @@ -1,59 +1,81 @@
> [...]
> -    sha256 = "0sbn0csaqb9cqi0z5fdwvnymkf84g64csg0s9mm6fzh0sm2mi0hz";
> -  };
> +    buildInputs = [ ncurses5 ] ++ lib.optional (type == "graphical") [ 
> +      SDL2 SDL2_image SDL2_net SDL2_mixer SDL2_ttf
> +      luajit
> +    ];
> +
> +    unpackPhase = ''

The default unpackPhase fails to unpack the files from indiedb.com, as they lack extensions. However, on trying this again I find that the URLs no longer work -- they're presumably temporary.

Not sure what to do about that. Ask the ADOM author, probably.
