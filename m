From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Fri, 06 Dec 2019 07:05:51 +0000
Message-ID: <66390.rc354689937@nixpkgs.nixlore.dev>
In-Reply-To: <66390.rc354612522@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev> <66390.rc354612522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r354689937
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ qmake qttools ];
> +  buildInputs = [ qtbase qtmultimedia libpng gsl libsndfile lzo ] ++
> +    lib.optionals opencl [ opencl-clhpp ocl-icd ];
> +
> +  sourceRoot = "source/mandelbulber2";
> +
> +  qmakeFlags = [ "SHARED_PATH=${placeholder ''out''}"

Done, I went with what you had, nixpkgs-fmt (which I wasn't aware of, thanks!) went for a brace-style spacing on the parentheses, e.g.
```
    (
     if opencl
     then "qmake/mandelbulber-opencl.pro"
     else "qmake/mandelbulber.pro"
    )
```
but I felt that was unnecessary so I went with what you have
