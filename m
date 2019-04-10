From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groove: init at 5.7.4
Date: Wed, 10 Apr 2019 00:45:37 +0000
Message-ID: <53803.rc273755014@nixpkgs.nixlore.dev>
In-Reply-To: <53803.patch.e7f021ca93be@nixpkgs.nixlore.dev>
References: <53803@nixpkgs.nixlore.dev> <53803.patch.e7f021ca93be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53803#discussion_r273755014
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/groove/default.nix b/pkgs/applications/science/programming/groove/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +
> +    mkdir -p $out/share/icons/hicolor/{16x16,32x32}/apps
> +    icotool -x -i 1 -o $out/share/icons/hicolor/32x32/apps/groove.png groove-green-g.ico
> +    icotool -x -i 2 -o $out/share/icons/hicolor/16x16/apps/groove.png groove-green-g.ico
> +  '';
> +
> +  meta = with stdenv.lib; {

Please add `platforms`
