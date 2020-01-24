From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: 1.0.1 -> 1.0.2
Date: Fri, 24 Jan 2020 14:06:11 +0000
Message-ID: <78409.rc370649617@nixpkgs.nixlore.dev>
In-Reply-To: <78409.patch.8a9fffcd62b5@nixpkgs.nixlore.dev>
References: <78409@nixpkgs.nixlore.dev> <78409.patch.8a9fffcd62b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78409#discussion_r370649617
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/jetbrains-mono/default.nix b/pkgs/data/fonts/jetbrains-mono/default.nix
> @@ -1,20 +1,20 @@
> [...]
> -    unzip $downloadedFile
> -    install -m444 -Dt $out/share/fonts/truetype ttf/*.ttf
> -    install -m444 -Dt $out/share/fonts/woff/ web/woff/*.woff
> -    install -m444 -Dt $out/share/fonts/woff2/ web/woff2/*.woff2
> +    mkdir -p $out/share/fonts
> +    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +    unzip -j $downloadedFile \*.woff -d $out/share/fonts/woff
> +    unzip -j $downloadedFile \*.woff -d $out/share/fonts/woff2

I think it should be `\*.woff2` on the second line.
