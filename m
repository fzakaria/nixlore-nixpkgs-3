From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twemoji-color-font: use installFonts
Date: Thu, 17 Dec 2026 08:02:04 +0000
Message-ID: <603449.rc4958997959@nixpkgs.nixlore.dev>
In-Reply-To: <603449.patch.52c1cd573127@nixpkgs.nixlore.dev>
References: <603449@nixpkgs.nixlore.dev> <603449.patch.52c1cd573127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603449#discussion_r4958997959
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217080204.aDAdwEjx_7lAQ-HH-oAbyyNlPDqPaeyZ4YCZ5sXgeJ4@z>

> diff --git a/pkgs/by-name/tw/twemoji-color-font/package.nix b/pkgs/by-name/tw/twemoji-color-font/package.nix
> @@ -3,25 +3,24 @@
> [...]
>  
> -  installPhase = ''
> -    runHook preInstall
> -    install -Dm755 TwitterColorEmoji-SVGinOT.ttf $out/share/fonts/truetype/TwitterColorEmoji-SVGinOT.ttf
> -    install -Dm644 fontconfig/46-twemoji-color.conf $out/etc/fonts/conf.d/46-twemoji-color.conf
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [ installFonts ];

Does it just scan the entire PWD recursively for fonts and fontconfig files? The manual is a bit unclear about the hook's behaviour.
