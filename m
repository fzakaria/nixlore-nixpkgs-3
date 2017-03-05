From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 18:57:22 +0000
Message-ID: <23535.rc104320636@nixpkgs.nixlore.dev>
In-Reply-To: <23535.rc104318076@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.rc104318076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104320636
X-GitHub-Login: matthiasbeyer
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

No, I mean we should ask the python guys from nixpkgs to ensure that we can remove `self` here.

`self` is commonly used to refer to the attribute set currently in, so this would bring everything from the current set into the scope of the expression. But my guess is that we do not need it, as we do not refer to something from `self`, like `self.somepackage`, but rather to `pkgs.somepackage` - so bringing `pkgs` into scope like so:

```nix
with pkgs; [ libxml2 libxslt ];
```

would make more sense to me. But as said: I'm not into the python-packaging ecosystem that much, so I would say we need someone from the python packaging team to approve what I suggest.
