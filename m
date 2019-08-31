From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Sat, 31 Aug 2019 01:54:24 +0000
Message-ID: <66390.rc319707225@nixpkgs.nixlore.dev>
In-Reply-To: <66390.r282287686@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev> <66390.r282287686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r319707225
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "mandelbulber2";
> +    rev = "refs/tags/${version}";
> +    sha256 = "10kq30mxryq78kgsrqwpmws4knz7yfzhdq4zhl28rrz2k1bydgij";
> +  };
> +
> +  nativeBuildInputs = [ qmake qttools ];
> +  buildInputs = [ qtbase qtmultimedia libpng gsl libsndfile lzo ] ++
> +    stdenv.lib.optionals opencl [ opencl-clhpp ocl-icd ];

`stdenv.lib` -> `lib`.
