From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: init at 2020.09
Date: Mon, 05 Oct 2020 22:16:47 +0000
Message-ID: <86894.rc499902493@nixpkgs.nixlore.dev>
In-Reply-To: <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
References: <86894@nixpkgs.nixlore.dev> <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86894#discussion_r499902493
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p $out
> +    cp -R usr/* $out/
> +    cp ${luajit}/bin/luajit $out/lib/koreader/luajit
> +    find $out -xtype l -delete
> +    for i in ${noto-fonts}/share/fonts/truetype/noto/*; do
> +        ln -s "$i" $out/lib/koreader/fonts/noto/
> +    done
> +    ln -s "${font-droid}/share/fonts/opentype/NerdFonts/Droid Sans Mono Nerd Font Complete Mono.otf" $out/lib/koreader/fonts/droid/DroidSansMono.ttf

This line's pretty long. I would split it over two lines with a backslash.
