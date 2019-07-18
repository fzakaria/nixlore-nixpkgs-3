From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: improvements from previous PR
Date: Thu, 18 Jul 2019 00:21:19 +0000
Message-ID: <65008.rc304692682@nixpkgs.nixlore.dev>
In-Reply-To: <65008.patch.0cd086946251@nixpkgs.nixlore.dev>
References: <65008@nixpkgs.nixlore.dev> <65008.patch.0cd086946251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65008#discussion_r304692682
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -10,20 +10,30 @@ in fetchFromGitHub {
> [...]
> +  # Both methods produce the same file, but this way
> +  # we can safely reason about what version it is.
>    postFetch = ''
> -    tar xf $downloadedFile --strip=1
> -    unzip public/VictorMonoAll.zip TTF/\*
> -    mkdir -p $out/share/fonts/truetype/${pname}
> -    cp TTF/*.ttf $out/share/fonts/truetype/${pname}
> +  tar xvf $downloadedFile --strip-components=2 --wildcards \*/public/VictorMonoAll.zip

Missing indent
