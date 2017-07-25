From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add libcurl to radarr + sonarr wrappers
Date: Tue, 25 Jul 2017 11:04:14 +0000
Message-ID: <27628.rc129274631@nixpkgs.nixlore.dev>
In-Reply-To: <27628.rc129265482@nixpkgs.nixlore.dev>
References: <27628@nixpkgs.nixlore.dev> <27628.rc129265482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27628#discussion_r129274631
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>  
>      makeWrapper "${mono}/bin/mono" $out/bin/Radarr \
>        --add-flags "$out/share/${name}/Radarr.exe" \
> +      --prefix LD_LIBRARY_PATH ':' "${curl.out}/lib" \

Thanks- didn't know about `makeLibraryPath`, have updated.
