From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Wed, 07 Feb 2018 19:20:03 +0000
Message-ID: <34706.rc166726277@nixpkgs.nixlore.dev>
In-Reply-To: <34706.patch.8e16019d139e@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev> <34706.patch.8e16019d139e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#discussion_r166726277
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xjump/default.nix b/pkgs/games/xjump/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    install -m 755 xjump $out/bin
> +    cp -R themes $out/share/xjump
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "The falling tower game";
> +    maintainers = with maintainers; [ pmeunier ];
> +    platforms = platforms.linux;
> +  };

Is it known to not work on other platforms? Just curious, might be worth letting builders find out.  Deps on basic Xlibs suggest it might.

More importantly, please add the license which appears to be GPL2: https://github.com/hugomg/xjump/blob/e7f20fb8c2c456bed70abb046c1a966462192b80/COPYING
