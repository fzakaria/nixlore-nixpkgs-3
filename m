From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobmoji: Init at 2019-06-14-Emoji-12
Date: Tue, 17 Sep 2019 20:15:24 +0000
Message-ID: <65507.rc325364550@nixpkgs.nixlore.dev>
In-Reply-To: <65507.rc324850645@nixpkgs.nixlore.dev>
References: <65507@nixpkgs.nixlore.dev> <65507.rc324850645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65507#discussion_r325364550
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/blobmoji/default.nix b/pkgs/data/fonts/blobmoji/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postPatch = ''
> +    sed -i 's,^PNGQUANT :=.*,PNGQUANT := ${pngquant}/bin/pngquant,' Makefile
> +    patchShebangs flag_glyph_name.py
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/noto
> +    cp NotoColorEmoji.ttf fonts/Blobmoji.ttf $out/share/fonts/noto

Fontconfig chooses a font based on distance from a vector of properties. File name is [one of the matched properties](https://www.freedesktop.org/software/fontconfig/fontconfig-user.html#AEN21) but I doubt either of them would win based on that, unless the application explicitly asked for that file name. Not sure what happens when both have the same distance, would need to see the files. On the other hand, if `NotoColorEmoji.ttf` fits better, it could definitely win.
