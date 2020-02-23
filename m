From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Sun, 23 Feb 2020 23:18:28 +0000
Message-ID: <80913.rc383049031@nixpkgs.nixlore.dev>
In-Reply-To: <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383049031
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    otName=$(basename $(stripHash $curSrc))
> +    cp $curSrc ./$otName
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/misc
> +    mkdir -p $out/share/fonts/truetype
> +    cp -a *.otf $out/share/fonts/misc/

I believe `.otf` fonts should go to `$out/share/fonts/opentype` -- this is why I think that: https://github.com/NixOS/nixpkgs/blob/92442113a39bd1c4d6b9923df71c95a70e32de8f/pkgs/data/fonts/unscii/default.nix#L32
