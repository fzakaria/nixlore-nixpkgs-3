From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP emby: 3.5.2.0 -> 3.5.3.0 and migration from mono to dotnet
Date: Tue, 02 Oct 2018 14:47:02 +0000
Message-ID: <47659.rc221981681@nixpkgs.nixlore.dev>
In-Reply-To: <47659.patch.c2e269ea05df@nixpkgs.nixlore.dev>
References: <47659@nixpkgs.nixlore.dev> <47659.patch.c2e269ea05df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659#discussion_r221981681
X-GitHub-Login: baracoder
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

I suspect this will copy `env-vars` file to the destination directory, which can contain references to other packages not needed at runtime, similar to #47269
