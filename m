From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nudoku: init at 1.0.0
Date: Mon, 22 Jul 2019 08:30:59 +0000
Message-ID: <65251.rc305727670@nixpkgs.nixlore.dev>
In-Reply-To: <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
References: <65251@nixpkgs.nixlore.dev> <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65251#discussion_r305727670
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  preInstall = ''
> +    mkdir -p {share/man,bin}
> +  '';
> +  meta = {
> +    inherit (s) version;
> +    description = ''A ncurses based sudoku game'';
> +    license = stdenv.lib.licenses.gpl3;
> +    maintainers = [ "Manuel Reinhardt <manuel.reinhardt@neon-cathedral.net>" ];

Should refer to an entry in the maintainer list and not be a string :)
