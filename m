From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP emby: 3.5.2.0 -> 3.5.3.0 and migration from mono to dotnet
Date: Tue, 02 Oct 2018 19:20:05 +0000
Message-ID: <47659.rc222079648@nixpkgs.nixlore.dev>
In-Reply-To: <47659.rc221981681@nixpkgs.nixlore.dev>
References: <47659@nixpkgs.nixlore.dev> <47659.rc221981681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659#discussion_r222079648
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -21,26 +21,22 @@ stdenv.mkDerivation rec {
> [...]
> +    rm -rf {electron,runtimes}
>    '';
>  
>    installPhase = ''
> -    mkdir -p "$out/bin"
> -    cp -r * "$out/bin"
> +    install -dm 755 "$out/usr/lib/emby-server"
> +    cp -r * "$out/usr/lib/emby-server"

I can't figure out what shouldn't be copied. By inspecting the result simlink it seems that only needed files are here.
