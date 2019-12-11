From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 22:21:43 +0000
Message-ID: <75522.rc356866853@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356758100@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356758100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356866853
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -12,13 +27,13 @@ stdenv.mkDerivation rec {
> [...]
> +    qtbase
>    ];
>  
> -  nativeBuildInputs = [ pkgs.qt5.wrapQtAppsHook ];
> -
> -  qtWrapperArgs = [ ''--suffix LD_LIBRARY_PATH : ${ldLibraryPath}'' ];
> +  qtWrapperArgs = [
> +    ''--suffix LD_LIBRARY_PATH : ${ldLibraryPath}''

I think you still need to add the libraries you want `autoPatchelfHook` to include to `buildInputs`, see https://nixos.wiki/wiki/Packaging/Binaries for more info.
