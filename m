From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: optionally wrap mediaplayer.py
Date: Wed, 22 Apr 2020 01:52:13 +0000
Message-ID: <85507.rc412610455@nixpkgs.nixlore.dev>
In-Reply-To: <85507@nixpkgs.nixlore.dev>
References: <85507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85507#discussion_r412610455
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -46,6 +52,13 @@
>        "-Dsystemd=disabled"
>      ];
>  
> +    preFixup = stdenv.lib.optional withMediaPlayer ''
> +    cp $src/resources/custom_modules/mediaplayer.py $out/bin/waybar-mediaplayer.py
> +
> +    wrapProgram $out/bin/waybar-mediaplayer.py \
> +      --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"

this is not indented properly
