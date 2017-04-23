From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz, rambox: cleanup
Date: Sun, 23 Apr 2017 13:20:58 +0000
Message-ID: <25020.rc112833821@nixpkgs.nixlore.dev>
In-Reply-To: <25020.patch.744643cda707@nixpkgs.nixlore.dev>
References: <25020@nixpkgs.nixlore.dev> <25020.patch.744643cda707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25020#discussion_r112833821
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
> @@ -42,19 +45,20 @@ in stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" Franz
> -    patchelf --set-rpath "$out/share/franz:${stdenv.lib.makeLibraryPath deps}" Franz
> +    patchelf --set-rpath "$out/opt/franz:${stdenv.lib.makeLibraryPath deps}" Franz

why is "opt" more appropriate than "share"?
