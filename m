From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Wed, 07 Feb 2018 19:40:44 +0000
Message-ID: <34706.rc166732330@nixpkgs.nixlore.dev>
In-Reply-To: <34706.rc166728911@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev> <34706.rc166728911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#discussion_r166732330
X-GitHub-Login: dtzWill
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

Up to you if you want to fix the highscores situation, I think ignoring it for now is fine.
