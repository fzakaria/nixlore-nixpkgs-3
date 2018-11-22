From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: make cross-compile on windows
Date: Thu, 22 Nov 2018 21:38:13 +0000
Message-ID: <50928.rc235821129@nixpkgs.nixlore.dev>
In-Reply-To: <50928.patch.3681fa5456f7@nixpkgs.nixlore.dev>
References: <50928@nixpkgs.nixlore.dev> <50928.patch.3681fa5456f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50928#discussion_r235821129
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
> @@ -1,24 +1,28 @@
> [...]
>      cd $NIX_BUILD_TOP/go/src/$goPackagePath
>    '';
>  
> -  buildPhase = ''
> -    make BASH_PATH=${bash}/bin/bash
> -  '';
> +  patches = [
> +    ./build.patch

https://github.com/direnv/direnv/pull/417
