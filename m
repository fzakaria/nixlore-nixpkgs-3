From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: 11.3 -> 12.0
Date: Wed, 26 Jun 2019 06:14:51 +0000
Message-ID: <63620.rc297497617@nixpkgs.nixlore.dev>
In-Reply-To: <63620.rc296754397@nixpkgs.nixlore.dev>
References: <63620@nixpkgs.nixlore.dev> <63620.rc296754397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63620#discussion_r297497617
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -99,8 +99,9 @@ stdenv.mkDerivation rec {
>  
>      # Fix xkeyboard config path for Qt
>      for path in mathematica Mathematica; do
> -      line=$(grep -n QT_PLUGIN_PATH $path | sed 's/:.*//')
> -      sed -i -e "$line iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"" $path
> +      for line in $(grep -n QT_PLUGIN_PATH $path | sed 's/:.*//'); do

Using `sed`'s built-in function to reference places to change is indeed better than referencing with line numbers, especially in this case, because after each iteration of the `for` loop the old line numbers will become invalid.

Considering that exporting `QT_XKB_CONFIG_ROOT` needs to be done only once, this is perhaps better:

```
sed -i -e "/^\"\${MathematicaFE/iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"\n" $path
```

As for dropping 11.3, I think perhaps it would be better to still provide it in another file, e.g. `11.nix`, just like what we do for 10 and 9 now. How do you think?
