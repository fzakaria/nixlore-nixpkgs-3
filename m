From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Fri, 08 May 2020 16:50:13 +0000
Message-ID: <85744.rc422251435@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc421875134@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc421875134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r422251435
X-GitHub-Login: ghost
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

Running the build and searching through the log I'm not seeing -DNDEBUG and it's using -02 by default. I believe we need these manually defined. 

> Sorry I'm not being more help

You have good suggestions, thanks! :)
