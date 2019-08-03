From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.4 -> 18.2.9
Date: Sat, 03 Aug 2019 15:39:25 +0000
Message-ID: <65473.rc310355264@nixpkgs.nixlore.dev>
In-Reply-To: <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
References: <65473@nixpkgs.nixlore.dev> <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65473#discussion_r310355264
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -1,64 +1,82 @@
> [...]
> +
> +    sed -i '/ --login/d' bin/smartgit.sh
> +    mkdir -pv $out/{bin,share/icons,share/applications}
> +    cp -av ./{dictionaries,lib} $out/
> +    cp -av bin/smartgit.sh $out/bin/smartgit
> +    ln -sfv $out/bin/smartgit $out/bin/smartgithg
> +    cp -av $desktopItem/share/applications/* $out/share/applications/
> +    cp -av bin/*.{png,svg} $out/share/icons/

These `png` need to be installed to paths like
`share/icons/hicolor/16x16/apps/smartgit.png`

I'd adapt something like
* https://github.com/NixOS/nixpkgs/blob/38b43eeed4326fb1b93d8388d405ac04f7eef809/pkgs/applications/networking/instant-messengers/zoom-us/default.nix#L89

And the svg should be installed to `share/icons/hicolor/scalable/apps/smartgit.svg`.
