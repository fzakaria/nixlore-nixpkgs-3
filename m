From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scid-vs-pc: 4.18.1 -> 4.19
Date: Sat, 02 Feb 2019 02:23:29 +0000
Message-ID: <53800.rc253249566@nixpkgs.nixlore.dev>
In-Reply-To: <53800.patch.b7f7b5e8beea@nixpkgs.nixlore.dev>
References: <53800@nixpkgs.nixlore.dev> <53800.patch.b7f7b5e8beea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53800#discussion_r253249566
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scid-vs-pc/default.nix b/pkgs/games/scid-vs-pc/default.nix
> @@ -42,23 +42,37 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp $desktopItem/share/applications/* $out/share/applications/
> +
> +    mkdir -p $out/share/pixmaps
> +    cp icons/scid.png $out/share/pixmaps/

```suggestion
    install -D icons/scid.png "$out"/share/icons/hicolor/128x128/apps/scid.png
```
Because of `-D` you won't need the `mkdir -p $out/share/pixmaps` above
