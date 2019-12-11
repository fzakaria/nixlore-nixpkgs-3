From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 13:29:33 +0000
Message-ID: <75494.rc356597851@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356597851
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    substituteInPlace src/gtk-2.0/render-assets-dark.sh \
> +      --replace '/usr/bin/optipng' '${optipng}/bin/optipng'
> +
> +    substituteInPlace src/gtk-3.0/gtk-common/render-asset.sh \
> +      --replace '/usr/bin/inkscape' '${inkscape}/bin/inkscape'
> +
> +    substituteInPlace src/gtk-3.0/gtk-common/render-asset.sh \
> +      --replace '/usr/bin/optipng' '${optipng}/bin/optipng'

You could simplify this a bit with a loop like so:

```
    for file in $(find -name render-asset\*.sh); do
      substituteInPlace "$file" \
        --replace 'INKSCAPE="/usr/bin/inkscape"' \
                  'INKSCAPE="${inkscape}/bin/inkscape"' \
        --replace 'OPTIPNG="/usr/bin/optipng"' \
                  'OPTIPNG="${optipng}/bin/optipng"'
    done
```
