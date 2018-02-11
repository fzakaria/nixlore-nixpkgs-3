From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Sun, 11 Feb 2018 16:33:51 +0000
Message-ID: <34706.rc167440748@nixpkgs.nixlore.dev>
In-Reply-To: <34706.rc166728911@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev> <34706.rc166728911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#discussion_r167440748
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xjump/default.nix b/pkgs/games/xjump/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "e7f20fb8c2c456bed70abb046c1a966462192b80";
> +    sha256 = "0hq4739cvi5a47pxdc0wwkj2lmlqbf1xigq0v85qs5bq3ixmq2f7";
> +  };
> +  buildInputs = [ gcc autoconf automake xorg.libX11 xorg.libXt xorg.libXpm xorg.libXaw ];
> +  preConfigure = ''
> +    autoreconf --install
> +  '';
> +  installPhase = ''

Thanks for the review! I just fixed my mistakes (at least I hope), including the highscores, which are now configurable. I don't know what is the best way to install a system-wide highscores file, the behaviour now is to default to /var/xjump, and let the user create that directory and give it the appropriate permissions.
