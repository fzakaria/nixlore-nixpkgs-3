From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gshogi: init at 0.5.1
Date: Mon, 11 Jun 2018 19:06:02 +0000
Message-ID: <41840.rc194514117@nixpkgs.nixlore.dev>
In-Reply-To: <41840.patch.67fb4b09b8f2@nixpkgs.nixlore.dev>
References: <41840@nixpkgs.nixlore.dev> <41840.patch.67fb4b09b8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41840#discussion_r194514117
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gshogi/default.nix b/pkgs/games/gshogi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pygobject3
> +    pycairo
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A graphical implementation of the Shogi board game, also known as Japanese Chess";
> +    homepage = http://johncheetham.com/projects/gshogi/;
> +    license = licenses.gpl3;

Doesn't build on darwin (the error looks like incompatible code), please restrict to linux by adding
`platforms = platforms.linux;` here.
