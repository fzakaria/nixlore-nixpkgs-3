From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 19:54:47 +0000
Message-ID: <75494.rc356802920@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356802920
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    export HOME="$NIX_BUILD_ROOT"
> +
> +    patchShebangs .
> +
> +    for file in $(find -name render-\*.sh); do
> +      substituteInPlace "$file" \
> +        --replace 'INKSCAPE="/usr/bin/inkscape"' \
> +                  'INKSCAPE="${inkscape}/bin/inkscape"' \

Wouldn't just the following be enough? 
```suggestion
                  'INKSCAPE="inkscape"' \
```
