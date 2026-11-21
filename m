From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:29:32 +0000
Message-ID: <587941.rc4652241167@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652241167
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112932.sOfIQzoiW3uCrCrUeYjFYXkmkCmosRUm7If19_HGSd8@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      icon = "rhine-music-database";
> +      categories = [
> +        "AudioVideo"
> +        "Audio"
> +        "Player"
> +      ];
> +    })
> +  ];

Let's match upstream's `prepareLinuxAppDir` by adding `genericName`, `comment`, `%U` in `exec`, and `startupWMClass`, and install all available icon sizes (`16`..`1024`) from `Assets/icons/`.

```nix
    for size in 16 32 64 128 256 512 1024; do
      install -Dm644 "../Assets/icons/icon-$size.png" \
        "$out/share/icons/hicolor/''${size}x''${size}/apps/rhine-music-database.png"
    done
```

```nix
  desktopItems = [
    (makeDesktopItem {
      name = "rhine-music-database";
      desktopName = "RHINE MUSIC DATABASE";
      genericName = "Music Library";
      comment = finalAttrs.meta.description;
      exec = "RhineMusicDatabase %U";
      icon = "rhine-music-database";
      categories = [
        "AudioVideo"
        "Audio"
        "Player"
      ];
      startupWMClass = "RhineMusicDatabase";
    })
  ];
```
