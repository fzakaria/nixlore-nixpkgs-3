From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 18:54:17 +0000
Message-ID: <43559.rc202786682@nixpkgs.nixlore.dev>
In-Reply-To: <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev> <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#discussion_r202786682
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -209,8 +209,8 @@ let
>    nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
>  
>    buildPkgDb = ghcName: packageConfDir: ''
> -    if [ -d "$p/lib/${ghcName}/package.conf.d" ]; then
> -      cp -f "$p/lib/${ghcName}/package.conf.d/"*.conf ${packageConfDir}/
> +    if [ -d "$p/${ghcName}/package.conf.d" ]; then
> +      cp -f "$p/${ghcName}/package.conf.d/"*.conf ${packageConfDir}/

Dito. Why are you changing this?
