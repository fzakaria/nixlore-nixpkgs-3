From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nudoku: init at 1.0.0
Date: Mon, 22 Jul 2019 08:31:47 +0000
Message-ID: <65251.rc305727969@nixpkgs.nixlore.dev>
In-Reply-To: <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
References: <65251@nixpkgs.nixlore.dev> <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65251#discussion_r305727969
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +  meta = {
> +    inherit (s) version;
> +    description = ''A ncurses based sudoku game'';
> +    license = stdenv.lib.licenses.gpl3;
> +    maintainers = [ "Manuel Reinhardt <manuel.reinhardt@neon-cathedral.net>" ];
> +    platforms = stdenv.lib.platforms.linux;
> +    homepage = https://github.com/jubalh/nudoku;

Non-quoted URLs scheme will go away, so it should be a string.
