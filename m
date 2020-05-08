From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Fri, 08 May 2020 10:56:38 +0000
Message-ID: <85744.rc422079563@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc421875134@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc421875134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r422079563
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ autoconf autoconf-archive automake SDL2 libGL libGLU libogg opusfile alsaLib SDL2_net ];
> +
> +  preConfigure = "./autogen.sh";
> +
> +  preBuild = ''
> +    buildFlagsArray=( "CXXFLAGS=-O3 -DNDEBUG" )

@JoshuaFern I should have been more specific... I'm wondering if these values are needed **in the derivation** because maybe they are already implied by our build system. I don't know and this area is certainly a weak point in my knowledge. You could dig into our docs, builder code, or ping one of many people who know off the top of their head. Sorry I'm not being more help :disappointed:
