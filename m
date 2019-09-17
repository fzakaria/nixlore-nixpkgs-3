From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobmoji: Init at 2019-06-14-Emoji-12
Date: Tue, 17 Sep 2019 19:51:34 +0000
Message-ID: <65507.rc325354964@nixpkgs.nixlore.dev>
In-Reply-To: <65507.rc324850645@nixpkgs.nixlore.dev>
References: <65507@nixpkgs.nixlore.dev> <65507.rc324850645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65507#discussion_r325354964
X-GitHub-Login: samueldr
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

The thing is the filename is `NotoColorEmoji`, but the font name is `Blobmoji Regular`. I think (though I'm not sure) that this is an issue since both font files will respond to the `Blobmoji Regular` font name.

That is more confusing with the conflict with the presence of `NotoColorEmoji.ttf` file. The conflict breaks the assumption that the noto color emoji font (by name) is made available.

I'm not sure if either of @jtojnar or @worldofpeace would know more about issues this could cause (they recently worked on color emoji stuff).
