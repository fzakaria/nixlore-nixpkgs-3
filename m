From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crafty: 23.4 -> 25.0.1 (and: fix the build, remove obsolete options)
Date: Wed, 05 Oct 2016 11:41:59 +0000
Message-ID: <19229.rc81954013@nixpkgs.nixlore.dev>
In-Reply-To: <19229.patch.cc79c1c9f05e@nixpkgs.nixlore.dev>
References: <19229@nixpkgs.nixlore.dev> <19229.patch.cc79c1c9f05e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19229#discussion_r81954013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crafty/default.nix b/pkgs/games/crafty/default.nix
> @@ -1,658 +1,64 @@
> [...]
> +    mkdir "craftysrc"
> +    unzip $src -d craftysrc
> +    gunzip -c $startPgn > "craftysrc/start.pgn"
> +  '';
> +
> +  buildPhase = ''
> +    cd craftysrc
> +    make unix-gcc

so the assumption that this line build on both platforms?
