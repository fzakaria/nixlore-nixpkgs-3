From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Mon, 16 Jul 2018 15:22:00 +0000
Message-ID: <43612.rc202723809@nixpkgs.nixlore.dev>
In-Reply-To: <43612.patch.f8fb13e64caf@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev> <43612.patch.f8fb13e64caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#discussion_r202723809
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -192,7 +194,19 @@ in stdenv.mkDerivation rec {
> [...]
>        --set MPV "$out/bin/mpv"
> -  '';
> +
> +  '' + optionalString stdenv.isDarwin (''
> +    mkdir -p $out/Applications
> +    cp -r build/mpv.app $out/Applications
> +    wrapProgram $out/Applications/mpv.app/Contents/MacOS/mpv \
> +      --add-flags "--scripts=${concatStringsSep "," scripts}" \

It would be nice to refactor this to avoid duplication. In these cases it may make sense to just do:

```
mkdir -p $out/Applications
cp -r build/mpv.app $out/Applications 
rm $out/Applications/mpv.app/Contents/MacOS/mpv
ln -s $out/bin/mpv $out/Applications/mpv.app/Contents/MacOS/mpv
```
