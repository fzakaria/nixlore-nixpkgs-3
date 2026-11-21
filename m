From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:29:06 +0000
Message-ID: <587941.rc4652239673@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652239673
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112906.AlEfVNb9662bFJxX75M3ij9A8DcCE-YxrLRrqlI6a6Q@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    ln -s ${lib.getLib ffmpeg}/lib/libswresample.so.* "$out/lib/"
> +    ln -s ${lib.getLib ffmpeg}/lib/libavutil.so.* "$out/lib/"
> +    install -Dm644 ../Assets/icons/icon-256.png \
> +      "$out/share/icons/hicolor/256x256/apps/rhine-music-database.png"
> +  '';
> +  preFixup = ''
> +    qtWrapperArgs+=(--set-default RHINE_RESOURCES "$out/share/rhine-music-database")
> +  '';

`qtWrapperArgs` can be set directly as a derivation attribute instead of mutating it in `preFixup`. See [the Qt docs](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt):

```suggestion
  qtWrapperArgs = [
    "--set-default"
    "RHINE_RESOURCES"
    "${placeholder "out"}/share/rhine-music-database"
  ];
```
