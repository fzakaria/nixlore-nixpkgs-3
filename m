From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Wed, 07 Feb 2018 19:17:04 +0000
Message-ID: <34706.rc166725375@nixpkgs.nixlore.dev>
In-Reply-To: <34706.patch.8e16019d139e@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev> <34706.patch.8e16019d139e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#discussion_r166725375
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xjump/default.nix b/pkgs/games/xjump/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "2.9.3";
> +  src = fetchFromGitHub {
> +    owner = "hugomg";
> +    repo = "xjump";
> +    rev = "e7f20fb8c2c456bed70abb046c1a966462192b80";
> +    sha256 = "0hq4739cvi5a47pxdc0wwkj2lmlqbf1xigq0v85qs5bq3ixmq2f7";
> +  };
> +  buildInputs = [ gcc autoconf automake xorg.libX11 xorg.libXt xorg.libXpm xorg.libXaw ];

autoconf & automake should be nativeBuildInputs.

Consider replacing these (and the preConfigure attribute) with autoreconfHook (I haven't tested if this works).
