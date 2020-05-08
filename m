From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Fri, 08 May 2020 00:47:53 +0000
Message-ID: <85744.rc421874362@nixpkgs.nixlore.dev>
In-Reply-To: <85744.patch.b7e45f7bf1af@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.patch.b7e45f7bf1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r421874362
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ autoconf autoconf-archive automake SDL2 libGL libGLU libogg opusfile alsaLib SDL2_net ];
> +
> +  preConfigure = "./autogen.sh";

I'm really bad with `automake` and can never remember (nor care to...) but you might want to investigate `autoreconfHook` as it may (or may not...) be useful in your `nativeBuildInputs` rendering this line obsolete :thinking:
