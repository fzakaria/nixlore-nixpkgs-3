From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Mon, 23 Nov 2026 15:21:13 +0000
Message-ID: <587941.rc4667823483@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4667823483
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123152113.xvWpuXFT7ItLO8CAPnlkvgQPeREoWcBcy7vA3wsrbis@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +      mit
> +      mpl11
> +      lgpl21Only
> +      mpl20
> +      boost
> +      ofl
> +      unfree
> +    ];

Since several licenses come from vendored or bundled third-party components, it's better to annotate each entry with its source for clarity:

```suggestion
    license = with lib.licenses; [
      mit # Rhine-Music-Database, qrcodegen, Three.js, nodejs-mobile
      mpl11 # vendor/taglib (dual-licensed MPL-1.1 / LGPL-2.1)
      lgpl21Only # vendor/taglib, FFmpeg
      mpl20 # MusicBridge/lyrics-format.cjs (LyricsKit)
      boost # vendor/utfcpp (BSL-1.0)
      ofl # Noto Sans Symbols 2 font
      unfree # MiSans font and Arknights-derived assets
    ];
```
