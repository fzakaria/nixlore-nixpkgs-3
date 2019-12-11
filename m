From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 18:40:48 +0000
Message-ID: <75522.rc356767426@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356758100@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356758100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356767426
X-GitHub-Login: Enteee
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

I was thinking about refactoring this derivation in a second pull request. For now I would just like to get this working again. As you can see from the change, the original derivation did set `LD_LIBRARY_PATH` already.
