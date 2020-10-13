From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: init at 2020.09
Date: Tue, 13 Oct 2020 16:21:23 +0000
Message-ID: <86894.rc504086640@nixpkgs.nixlore.dev>
In-Reply-To: <86894.rc503661514@nixpkgs.nixlore.dev>
References: <86894@nixpkgs.nixlore.dev> <86894.rc503661514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86894#discussion_r504086640
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    for i in ${noto-fonts}/share/fonts/truetype/noto/*; do
> +        ln -s "$i" $out/lib/koreader/fonts/noto/
> +    done
> +    ln -s "${font-droid}/share/fonts/opentype/NerdFonts/Droid Sans Mono Nerd Font Complete Mono.otf" \
> +      $out/lib/koreader/fonts/droid/DroidSansMono.ttf
> +    wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
> +      stdenv.lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
> +    }

The reason to use `LD_LIBRARY_PATH` is because `libSDL2-2.0.so.0` is loaded from the lua ffi api (i.e. the file https://github.com/koreader/koreader/blob/master/setupkoenv.lua), which is not a elf executable. I think I need to patch the file itself or inject `LD_LIBRARY_PATH`.
