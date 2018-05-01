From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facette: init at 0.4.0
Date: Tue, 01 May 2018 19:54:06 +0000
Message-ID: <39756.rc185316872@nixpkgs.nixlore.dev>
In-Reply-To: <39756.patch.42170173402e@nixpkgs.nixlore.dev>
References: <39756@nixpkgs.nixlore.dev> <39756.patch.42170173402e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39756#discussion_r185316872
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/facette/default.nix b/pkgs/servers/monitoring/facette/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1m7krq439qlf7b4l4bfjw0xfvjgj67w59mh8rf7c398rky04p257";
> +  };
> +  nativeBuildInputs = [ go pkgconfig nodejs nodePackages.npm pandoc ];
> +  buildInputs = [ rrdtool ];
> +  preBuild = ''
> +    export HOME="$NIX_BUILD_ROOT" # npm needs a writable home
> +  '';
> +  installPhase = "make PREFIX=$out install";

Please use  `makeFlags` instead of overwriting `installPhase`. Eg. `makeFlags = [ "PREFIX=$(out)" ];`
