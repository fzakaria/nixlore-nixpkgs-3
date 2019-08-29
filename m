From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twitter-color-emoji: init at 12.1.2
Date: Thu, 29 Aug 2019 18:20:54 +0000
Message-ID: <67701.rc319208705@nixpkgs.nixlore.dev>
In-Reply-To: <67701.patch.4e4d67b79f0b@nixpkgs.nixlore.dev>
References: <67701@nixpkgs.nixlore.dev> <67701.patch.4e4d67b79f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67701#discussion_r319208705
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/twitter-color-emoji/default.nix b/pkgs/data/fonts/twitter-color-emoji/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    which
> +    zopfli
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs ./flag_glyph_name.py
> +
> +    sed 's/Noto Color Emoji/Twitter Color Emoji/; s/NotoColorEmoji/TwitterColorEmoji/; s/Copyright .* Google Inc\./Twitter, Inc and other contributors./; s/ Version .*/ ${version}/; s/.*is a trademark.*//; s/Google, Inc\./Twitter, Inc and other contributors/; s,http://www.google.com/get/noto/,https://twemoji.twitter.com/,; s/.*is licensed under.*/      Creative Commons Attribution 4.0 International/; s,http://scripts.sil.org/OFL,http://creativecommons.org/licenses/by/4.0/,' NotoColorEmoji.tmpl.ttx.tmpl > TwitterColorEmoji.tmpl.ttx.tmpl

Big nit here, this line is kinda scary long.
