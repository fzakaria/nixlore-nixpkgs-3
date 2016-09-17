From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sauce-connect: 4.3.16 -> 4.4.0
Date: Sat, 17 Sep 2016 20:32:45 +0000
Message-ID: <18670.rc79291472@nixpkgs.nixlore.dev>
In-Reply-To: <18670.patch.7e7a54aba065@nixpkgs.nixlore.dev>
References: <18670@nixpkgs.nixlore.dev> <18670.patch.7e7a54aba065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18670#discussion_r79291472
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
> @@ -4,27 +4,24 @@ with lib;
> [...]
> -   ++ (lib.optionals (stdenv.system != "x86_64-darwin") [ "patchPhase" ])
> -   ++ [ "installPhase " ];
>  
> -  patchPhase = ''
> +  patchPhase = stdenv.lib.optionalString stdenv.isLinux ''
>      patchelf \
>        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
>        --set-rpath "$out/lib:${makeLibraryPath [zlib]}" \

I think `$out/lib` doesn't exist, pretty sure the stdenv will strip this from the binary because it's not used.
