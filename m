From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Mon, 02 Sep 2019 16:23:08 +0000
Message-ID: <66390.rc320013716@nixpkgs.nixlore.dev>
In-Reply-To: <66390@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r320013716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [ qmake qttools ];
> +  buildInputs = [ qtbase qtmultimedia libpng gsl libsndfile lzo ] ++
> +    lib.optionals opencl [ opencl-clhpp ocl-icd ];
> +
> +  sourceRoot = "source/mandelbulber2";
> +
> +  qmakeFlags = [ "DEFINES+=SHARED_DIR=\\\\\\\"\${out}/share/mandelbulber2\\\\\\\""

You can use `''` strings to get rid of slash in each of `\"` and `\\`. You can also use `${placeholder "out"}` to avoid another one.
```suggestion
  qmakeFlags = [ ''DEFINES+=SHARED_DIR=\\\"${placeholder "out"}/share/mandelbulber2\\\"''
```
