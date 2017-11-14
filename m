From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbterm: fix build on non-x86
Date: Tue, 14 Nov 2017 09:01:40 +0000
Message-ID: <31628.rc150771218@nixpkgs.nixlore.dev>
In-Reply-To: <31628.rc150681129@nixpkgs.nixlore.dev>
References: <31628@nixpkgs.nixlore.dev> <31628.rc150681129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31628#discussion_r150771218
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fbterm/default.nix b/pkgs/os-specific/linux/fbterm/default.nix
> @@ -9,7 +9,8 @@ let
>      url="http://fbterm.googlecode.com/files/fbterm-1.7.0.tar.gz";
>      sha256="0pciv5by989vzvjxsv1jsv4bdp4m8j0nfbl29jm5fwi12w4603vj";
>    };
> -  buildInputs = [gpm freetype fontconfig ncurses libx86];
> +  buildInputs = [gpm freetype fontconfig ncurses libx86]
> +    ++ lib.optional (stdenv.isi686 || stdenv.isx86_64) libx86;

That would be a cherry-pick gone wrong, whoops! Fixed.
