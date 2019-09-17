From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobmoji: Init at 2019-06-14-Emoji-12
Date: Tue, 17 Sep 2019 11:28:29 +0000
Message-ID: <65507.rc325115095@nixpkgs.nixlore.dev>
In-Reply-To: <65507.rc324850645@nixpkgs.nixlore.dev>
References: <65507@nixpkgs.nixlore.dev> <65507.rc324850645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65507#discussion_r325115095
X-GitHub-Login: dasJ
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

I'm aware of the potential conflict. But as blobmoji is just noto color with additional blobby emoji so it's unlikely somebody would use both at the same time.
