From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP emby: 3.5.2.0 -> 3.5.3.0 and migration from mono to dotnet
Date: Tue, 02 Oct 2018 22:23:42 +0000
Message-ID: <47659.rc222131404@nixpkgs.nixlore.dev>
In-Reply-To: <47659.patch.c2e269ea05df@nixpkgs.nixlore.dev>
References: <47659@nixpkgs.nixlore.dev> <47659.patch.c2e269ea05df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659#discussion_r222131404
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -21,26 +21,25 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
> -    mkdir -p "$out/bin"
> -    cp -r * "$out/bin"
> -
> -    makeWrapper "${mono54}/bin/mono" $out/bin/MediaBrowser.Server.Mono \
> -      --add-flags "$out/bin/MediaBrowser.Server.Mono.exe -ffmpeg ${ffmpeg}/bin/ffmpeg -ffprobe ${ffmpeg}/bin/ffprobe"
> +    install -dm 755 "$out/usr/lib/emby-server"

@nyanloutre This path shouldn't have `usr/` in the nix store.
