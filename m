From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 17:48:43 +0000
Message-ID: <23535.rc104318844@nixpkgs.nixlore.dev>
In-Reply-To: <23535.rc104318076@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.rc104318076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104318844
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -247,23 +255,27 @@ Python bindings to `libxml2` and `libxslt`. These libraries are only required
> [...]
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/l/lxml/${name}.tar.gz";
> +      sha256 = "16a0fa97hym9ysdk3rmqz32xdjqmy4w34ld3rm3jf5viqjx65lxk";
> +    };
>  
> -  buildInputs = with self; [ pkgs.libxml2 pkgs.libxslt ];
> +    buildInputs = with self; [ pkgs.libxml2 pkgs.libxslt ];

But this is Nix, not Python.  I just don't know what `self` in Nix is.  Nix manual does not mention it.
