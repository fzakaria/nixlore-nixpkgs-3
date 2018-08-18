From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegur: init at 0.701
Date: Sat, 18 Aug 2018 23:14:52 +0000
Message-ID: <45164.rc211087597@nixpkgs.nixlore.dev>
In-Reply-To: <45164.patch.ad7c58ec29b3@nixpkgs.nixlore.dev>
References: <45164@nixpkgs.nixlore.dev> <45164.patch.ad7c58ec29b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45164#discussion_r211087597
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vegur/default.nix b/pkgs/data/fonts/vegur/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rpmextract $src
> +    unzip vegur.zip
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/Vegur
> +    for f in *.otf; do
> +      cp "$f" $out/share/fonts/Vegur

Another nitpick: This can also be `cp *.otf $out/share/fonts/Vegur`
