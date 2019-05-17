From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adom: Rewrite derivation, add ascii-only variant
Date: Fri, 17 May 2019 19:05:39 +0000
Message-ID: <61543.rc285253173@nixpkgs.nixlore.dev>
In-Reply-To: <61543.rc284608653@nixpkgs.nixlore.dev>
References: <61543@nixpkgs.nixlore.dev> <61543.rc284608653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61543#discussion_r285253173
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

Debian has a thing against non-free software. It might be in the non-free repo, haven't checked.

The 'downloads' page does say to contact him if there are any packaging issues for new distros, so I'll do that.
