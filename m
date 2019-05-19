From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: add bundled libraries to LD_LIBRARY_PATH
Date: Sun, 19 May 2019 13:56:41 +0000
Message-ID: <61668.rc285381748@nixpkgs.nixlore.dev>
In-Reply-To: <61668.patch.5251cbb05126@nixpkgs.nixlore.dev>
References: <61668@nixpkgs.nixlore.dev> <61668.patch.5251cbb05126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61668#discussion_r285381748
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
> @@ -28,8 +44,8 @@ stdenv.mkDerivation rec {
>  
>      makeWrapper "${dotnet-sdk}/bin/dotnet" $out/bin/jellyfin \
>        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [
> -        sqlite
> -      ]}" \
> +        sqlite fontconfig freetype stdenv.cc.cc.lib

Are you sure these are needed? I would think it should at least link to the cc lib correctly.
